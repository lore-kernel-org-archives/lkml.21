Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.187.6.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797910420;
	b=QWzgQyZK6iv7fw4JhWPGPxK6b32KpDL3UJEeI8MWKfvRNiLG+fjxFZBWy5O2h5WqgWKn
	 STzGnDEq5DaYTKg/YIIIrgfaMQ5QfqmTVFx7lGBVn2wPXnBDQI9zoRLSxnN209ENyDfo5
	 3+TZXR+yU0fm8GxEJ5AiDfgb4AsmIr9gJRbFjSqDYSisHwE9z58LfT653zcuTR7tP9Ho2
	 OOFAAY3cmzJtQy506AUYAbwo5Y2QZLhPuEwWyfxXProp5pd8ijCLoDPXkJBbCLZbh2BfH
	 59EQq5cGMHYEHuNqm+TZgayhY4IGjz0PuRwwmjOmt0Vs8APO5ue7BdzAuMiFr6phezQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797910420;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=Io3Pwb+UdhOCCWU0Zi+AhfCSDWPuid+EVNMO0MvIZa4=;
	b=tJ7jnHJstP9gCkqlJUdmzWzNYW/AvTbQvd7sE1PF/bGi+dwK0ZSX92J9ZlpiXQf8FWNg
	 7c/nodfS/55GlDGbXJX2U8WPfnPdp2P0ipfdc+JiRAIV/hcnEcbnjqupB27xO6hl9fY/z
	 MNrYcIND3qUgJtGBJAHWtOysm/kj7rHxzfnGgB3BHZcwJq5hb4WIK5LmNMz/EmhtSazo3
	 pOPU2/kZ0B52cZZdCSaRDHGg6ra6FlkG+x3RZVjELsRhapHw6dM1k3fM15NQqVZZ1HlG8
	 xBel08L0Alp9KoBkpDjsGge+qUB0U2wTgVMK+MCFwCj638dU4+DIgxFQXVXrf+OnLLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b="PvZv/FmD";
	arc=none smtp.remote-ip=52.187.6.220
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [52.187.6.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6096D606A31A;
	Tue, 22 Dec 2026 03:33:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6096D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=PvZv/FmD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	MIME-Version; bh=Io3Pwb+UdhOCCWU0Zi+AhfCSDWPuid+EVNMO0MvIZa4=;
	b=PvZv/FmDyrOhD8BST3P5bBadEt5KVSMgxem5No8duzx9fI2VepwmJZVbbxIgW+
	SlTYtKBiY1mC9FvPJl80lN/muY6mwgKGXcztgwD03R0Cvsq58SxTFQP47r0zdg3g
	JpE8CclyZADyu84zwE/XmGx0z5pxKj/S661D4CPmIPLyk=
Received: from whu.edu.cn (unknown [10.1.14.8])
	by app2 (Coremail) with UTF8SMTP id Bw4BCgBHPRiO7ylr9TKMAA--.37630S2;
	Tue, 22 Dec 2026 11:33:34 +0800 (CST)
Received: from [127.0.0.1] (unknown [10.201.66.174])
	by mtasvr (Coremail) with SMTP id _____wDn7l6N7ylrfCodAQ--.3394S2;
	Tue, 22 Dec 2026 11:33:34 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Miri Korenblit <miriam.rachel.korenblit@intel.com>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [BUG] wifi: iwlwifi: pcie: trans_pcie->mutex deadlock with rfkill
 threaded IRQ
Date: Tue, 22 Dec 2026 11:33:33 +0800
Message-ID: <179791041361.243262.12037267037374848681@whu.edu.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:Bw4BCgBHPRiO7ylr9TKMAA--.37630S2
Authentication-Results: app2; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWxCw48CFWrGrWrXryktFWUJwb_yoWrtryUpr
	ZxGryjyr4kKr1j9F42ya1fZF1FgFs8uayUJwn29ws5Zr4DCryUtF43ta10qFyUKrWxXa4j
	yrWjva97Gr15JrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUvGb7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK
	6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE3s1lnxkEFVAIw2
	0F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF0cIa020Ex4CE44I2
	7wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E74AGY7Cv6cx26r4xMcIj6xkF7I0En7xvr7
	AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc2xSY4AK6svPMxAI
	w28IcxkI7VAKI48JMxAIw28IcVCjz48v1sIEY20_GF4l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr
	1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE
	14v26r1Y6r17MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7
	IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E
	87Iv67AKxVW8Jr0_Cr1UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr1j6F4UJbIYCTnIWIevJa
	73UjIFyTuYvjxUfSfODUUUU
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAgcJCGspRzUWfwAAsd

Hi maintainers,

I noticed this potential deadlock while reviewing the code paths on
v7.4-rc4 and wanted to report it for your confirmation.  Please let me
know if you need any further details or if you have a preferred fix
direction.

Thank you very much for your time.

Best regards,
Keqin Zhang

While auditing interrupt synchronization in
drivers/net/wireless/intel/iwlwifi/pcie/trans-gen2.c,
drivers/net/wireless/intel/iwlwifi/pcie/trans.c, and
drivers/net/wireless/intel/iwlwifi/pcie/rx.c, we found a deadlock between
device start/stop paths calling iwl_pcie_synchronize_irqs() under
trans_pcie->mutex and the threaded IRQ handler calling
iwl_pcie_handle_rfkill_irq() (verified on v7.4-rc4, commit
7cd8495c0f16).

Summary
-------
Both gen2 and gen1 PCIe transport paths invoke
iwl_pcie_synchronize_irqs() -> synchronize_irq() while holding
trans_pcie->mutex.  Meanwhile, the threaded IRQ handlers
iwl_pcie_irq_handler() and iwl_pcie_irq_msix_handler() call
iwl_pcie_handle_rfkill_irq(), which unconditionally acquires
mutex_lock(&trans_pcie->mutex).  If an RF-kill interrupt is running on
the IRQ thread while stop_device() or gen2 start_fw() holds
trans_pcie->mutex and waits in synchronize_irq(), both threads deadlock.

Call Paths
----------
Path A (holding trans_pcie->mutex across synchronize_irq()):
  iwl_trans_pcie_gen2_stop_device()   [pcie/trans-gen2.c:251]
    -> mutex_lock(&trans_pcie->mutex)
    -> _iwl_trans_pcie_gen2_stop_device() [pcie/trans-gen2.c:194]
      -> iwl_pcie_synchronize_irqs()  [pcie/trans.c:1268]
        -> synchronize_irq()

  iwl_trans_pcie_gen2_start_fw()      [pcie/trans-gen2.c:514, 535]
    -> mutex_lock(&trans_pcie->mutex)
    -> iwl_enable_rfkill_int()
    -> iwl_disable_interrupts()
    -> iwl_pcie_synchronize_irqs()    [pcie/trans-gen2.c:535]

  iwl_trans_pcie_stop_device()        [pcie/trans.c:1429]
    -> mutex_lock(&trans_pcie->mutex)
    -> _iwl_trans_pcie_stop_device(trans, false) [pcie/trans.c:1211]
      -> iwl_pcie_synchronize_irqs()

Path B (threaded IRQ acquiring trans_pcie->mutex):
  iwl_pcie_irq_handler()              [pcie/rx.c:2030]
  iwl_pcie_irq_msix_handler()         [pcie/rx.c:2476]
    -> iwl_pcie_handle_rfkill_irq(trans, true) [pcie/rx.c:1808]
      -> mutex_lock(&trans_pcie->mutex) [pcie/rx.c:1814]
      -> iwl_trans_pcie_rf_kill()     [pcie/trans.c:1437]
        -> lockdep_assert_held(&trans_pcie->mutex) [pcie/trans.c:1442]

Note that _iwl_trans_pcie_stop_device() takes a from_irq parameter to
skip synchronize_irq() when called directly from Path B, and gen1
iwl_trans_pcie_start_fw() (pcie/trans.c:1313-1315) already calls
iwl_pcie_synchronize_irqs() before taking trans_pcie->mutex, just as
op_mode_leave() does after unlocking it.  However, gen2 start_fw()
(trans-gen2.c:535) and both stop_device() paths still call
iwl_pcie_synchronize_irqs() under trans_pcie->mutex.

Why This Is Non-Trivial
-----------------------
In _iwl_trans_pcie_gen2_stop_device() and _iwl_trans_pcie_stop_device(),
iwl_pcie_synchronize_irqs() must complete before iwl_pcie_rx_napi_sync(),
iwl_txq_gen2_tx_free()/iwl_pcie_tx_stop(), and iwl_pcie_rx_stop() to
avoid freeing TX/RX rings while an IRQ handler is still active.
Temporarily unlocking trans_pcie->mutex around
iwl_pcie_synchronize_irqs() would leave the transport half-torn-down
(STATUS_DEVICE_ENABLED cleared while queues/APM are still active) and
exposed to concurrent start_hw()/start_fw()/op_mode_leave().
Conversely, removing trans_pcie->mutex from
iwl_pcie_handle_rfkill_irq() conflicts with iwl_trans_pcie_rf_kill()
(which asserts trans_pcie->mutex is held and on gen1 invokes
_iwl_trans_pcie_stop_device()).

Possible Fix Directions
-----------------------
1. Defer iwl_pcie_handle_rfkill_irq() op_mode notification / stop work
   to a work item outside the threaded IRQ handler (or guard RF-kill
   state with a separate mutex ordered outside/without synchronize_irq),
   checking STATUS_RFKILL_HW / wait_command_queue wakeups carefully.
2. Or serialize transport start/stop lifecycle with an outer state/ops
   mutex while using a finer lock for RF-kill state, and align gen2
   iwl_trans_pcie_gen2_start_fw() with gen1 trans.c:1313 by
   synchronizing IRQs before taking trans_pcie->mutex (while keeping
   the TOP-reset retry path safe).

Could the maintainers advise on the preferred synchronization model
between trans_pcie->mutex and RF-kill IRQ handling?

