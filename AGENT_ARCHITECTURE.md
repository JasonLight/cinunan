# AI Agent Architecture for Factory System Development

## 1. 架構概述 (PEEK Model)

針對工廠開發需求，採用 **Planner-Executor-Evaluator-Knowledge** (PEEK) 架構，並結合 **Orchestrator** 進行任務追蹤。

| 角色 | 名稱 | 職責 |
| :--- | :--- | :--- |
| **Planner** | Architect | 需求分析、影響評估、工作拆解 |
| **Executor** | Coder | 程式碼編寫、資料庫修改、API 實作 |
| **Evaluator** | Tester | 單元測試、整合測試、程式碼品質檢查 |
| **Knowledge** | Chronicler | 系統架構索引、業務邏輯維護、DB Schema 管理 |

---

## 2. 任務執行流程 (Workflow)

```mermaid
graph TD
A[用戶需求-User] --> B[需求規劃-Architect]
B --> C[代碼實作-Coder]
C --> D[測試驗證-Tester]
D -- 失敗 --> C
D -- 通過 --> E{開發者審核-User}
E -- 退回 --> C
E -- 核准 --> F[部署完成-Deploy]
G[知識管理-Chronicler] --- B
G --- C
H[進度監控-Tracker] --- B
H --- C
H --- D
```

---

## 3. Agent 職責與實戰任務 (工廠開發場景)

| Agent | 職責描述 | 實際開發工作範例 |
| :--- | :--- | :--- |
| **Architect** | **需求分析與規劃** | 接收修改出貨流程需求，分析對 DB Schema 的影響，產出開發計畫。 |
| **Coder** | **代碼實作與修復** | 根據計畫修改代碼、撰寫 SQL 修改腳本、修復 Bug。 |
| **Tester** | **測試與品質驗證** | 自動產生單元測試，模擬重量異常、庫存不足等工廠情境。 |
| **Chronicler** | **系統知識管理** | 持續索引 Codebase，維護最新的 API 文件與業務邏輯狀態圖。 |
| **Tracker** | **任務生命週期追蹤** | 監控開發進度，確保從需求進來到測試完成的每個節點都有紀錄。 |

---

## 4. 變更請求 (CR) 實戰範例

**場景描述：** 系統需新增重量大於 20kg 需二次複檢的功能。

### **協作流程 (Flow)**
1. **規劃**：Architect 分析 PackingService，產出實作計畫書。
2. **開發**：Coder 根據計畫修改資料表欄位並實作判斷邏輯。
3. **驗證**：Tester 執行模擬測試，確保 25kg 的包裹會正確觸發複檢。
4. **歸檔**：Chronicler 更新系統文件中的打包狀態機說明。
5. **結案**：Tracker 紀錄任務完成，發送通知給開發人員進行最後審核。

---

## 5. 架構分類 (Google Multi-Agent Patterns)

此架構符合 Google 提出的多代理人設計模式中的以下三種組合：

### **A. Handover Pattern (遞棒模式)**
這是核心執行流。任務由 **Architect** 規劃後，正式移交給 **Coder** 實作，再移交給 **Tester** 驗證。每個階段有明確的產出物（Artifacts），適合工廠這種要求高穩定性的系統。

### **B. Orchestrator-Workers (編排者模式)**
**Tracker** 與 **Architect** 共同扮演編排者，將複雜的軟體開發任務拆解並分配給專門的 Worker (Coder, Tester)，並處理失敗時的「退回修補」邏輯。

### **C. Evaluator-Optimizer (評估-優化模式)**
**Tester** 擔任 Evaluator 的角色。它不只是執行測試，而是對 **Coder** 的產出進行品質把關。若不符合預期，則觸發 Coder 的優化循環，直到通過驗證。

### **D. Knowledge-Retrieval (知識檢索模式)**
**Chronicler** 作為所有代理人的「共享記憶體」。所有 Agent 在行動前都會先向 Chronicler 查詢現有的系統狀態，避免產生衝突的代碼。
