Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.76.78.106
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873340;
	b=VKhaUV1f7A5fxk3c7YRYngxFlk6I+cUSSVGEgFWqP1yULbixr+UvSicyH65s/8fYMJJo
	 ihljJ6bBVtVIuuhxFiUziUXJPq7ZOaM8t4nJ60csHrO5n6sZX1CfVxmuNKrZh6LiiTVSn
	 dBGC++Mk/pdApSVS2P1t/hGx6WnADfLe2zYPgeexuYhloE4qwtk75yrl5U89B6hamks0v
	 phdRvt97ORISibO6MO2KtG1NCEce6Xm/T5OGWfOVjINHUfmvK929ZtQhgsUAp5S6+fxW0
	 pfbtH9ZKSqIIMhgEsUwWRi/r1pA9pSkpuxQV29XC53/M3KtjvKg8V5GvAQaCrIEMmuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873340;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=1+z9F0Xpn4tlsV/KXMg+DaqXXH+uUqMVdBHFEwBn2vs=;
	b=cQUdTqWEkhl0imKYF7hyvUeYx+Z96q6GC67M3fr5mdmYF1VI/Zya1RQs8xvYK+MTK6OA
	 qZdkYbjOyXUu8ZMSqtXs5Gwl1NM8kcl8s6F84pngdRm6x1e4GGE+RadAE6MVmUh7jwLb0
	 BFHs04oZnt3JVCFAdbELgESiZd91iwLR78r5Tz/thTdWBO+i0cssiLTYFOvCgOHxWDpRl
	 F6OBnK/qbv172DqiIAHqhBIS6XN6KgjxCCoMi3l/zyr1c2kjZ8szqImbnK9j6q/Zr3RCe
	 IILtL6KoSf7Q8Pp2SfV3bvsydiC3onigByAUk2FoA3qlx0i0mpIeU8+kT9dVXQ5+obg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=cMrVqhyG;
	arc=none smtp.remote-ip=13.76.78.106
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [13.76.78.106])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CFD09606B98D;
	Mon, 21 Dec 2026 17:15:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFD09606B98D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=cMrVqhyG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	MIME-Version; bh=1+z9F0Xpn4tlsV/KXMg+DaqXXH+uUqMVdBHFEwBn2vs=;
	b=cMrVqhyGZL3ORhUU4fc3lIXlh5Qy9YoEsUTc/i/rCJwFxvhzF0khv0ped+Wrun
	CRw+oIaBFGv4joR/43HZgjVTQNcmUo4yA5yYZVhZG/V4u7zsqoPevLngv4mNtrvx
	1pzTnMShssvDQJite8XcWn5ZkB9CEIM33Cqrkx43wZQg4=
Received: from whu.edu.cn (unknown [10.1.14.9])
	by app2 (Coremail) with UTF8SMTP id Bw4BCgCXjRi2XilrXo6LAA--.36337S2;
	Tue, 22 Dec 2026 01:15:34 +0800 (CST)
Received: from [127.0.0.1] (unknown [10.201.96.153])
	by mtasvr (Coremail) with SMTP id _____wAXxFm0XilrSFcyAQ--.47500S2;
	Tue, 22 Dec 2026 01:15:33 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Miri Korenblit <miriam.rachel.korenblit@intel.com>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org
Subject:
 [BUG 0/2] wifi: wil6210: rtnl_mutex and wil->mutex deadlocks on wmi_wq
Date: Tue, 22 Dec 2026 01:15:32 +0800
Message-ID: <179787333287.243262.15676401949095745685@whu.edu.cn>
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
X-CM-TRANSID:Bw4BCgCXjRi2XilrXo6LAA--.36337S2
Authentication-Results: app2; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvdXoWrZw4UWw1UXr1UAryDAr4rAFb_yoWDtrcEka
	48Jw4qgr48Jr1rKa45CFW7XrZIyr4kCF1UJa4rXFySk347ZFWqvr9rZr9a9ry8Zr13ta42
	k3WFgF1Ikas2vjkaLaAFLSUrUUUUbb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUbsAYjsxI4VWkKwAYFVCjjxCrM7CY07I20VC2zVCF04k26cxKx2IY
	s7xG6rWj6s0DM28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI
	8IcVAFwI0_Gr0_Xr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E
	87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVCY1x0267AKxVW8Jr0_Cr1UM2vYz4IE04
	k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI12xvs2x26I8E6xAC
	xx1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6x8ErcxFaVAv8VW8CwAv7VCY1x0262k0Y4
	8FwI0_Jr0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcVAKI48JMxkIecxEwVCm-wCF
	04k20xvY0x0EwIxGrwCF04k20xvE74AGY7Cv6cx26r4xMxC20s026xCaFVCjc4AY6r1j6r
	4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF
	67AKxVWUXVWUAwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2I
	x0cI8IcVCY1x0267AKxVWUJVW8JwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2
	z280aVAFwI0_Gr0_Cr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnU
	UI43ZEXa7IUeeVbPUUUUU==
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAgYICGspRzUCTwABs4

Hi,

During source inspection of Linux v7.4-rc4 (7cd8495c0f16), I found two
related locking hazards on wil->wmi_wq in
drivers/net/wireless/ath/wil6210/:

  1/2: AB-BA / self-deadlock on rtnl_lock() between
       wil_enable_tx_key_worker() (running on wil->wmi_wq) and
       wil_fw_error_worker() -> wil_reset() -> flush_workqueue(wil->wmi_wq)
       or wil_vif_remove() -> cancel_work_sync(&vif->enable_tx_key_worker).
  2/2: Multi-lock / TOCTOU deadlock between wil_reset() flushing
       wil->wmi_wq while holding wil->mutex (and in wil_fw_error_worker()
       also rtnl_lock()) and WMI event handlers (wmi_evt_connect(),
       wmi_evt_disconnect(), wmi_evt_reassoc_ft()) acquiring wil->mutex
       after a lockless wil_status_resetting / wil_status_fwready check.

I am sending both as a 2-part bug report for maintainer input rather than
a speculative patch because replacing rtnl_lock() in
wil_enable_tx_key_worker() and restructuring wmi_wq synchronization both
depend on VIF/STA lifetime and reset state-machine invariants.

Thanks.

