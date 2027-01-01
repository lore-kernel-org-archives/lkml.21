Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=132.226.202.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798818512;
	b=4wO0TECdmh4XdEbPWLao5sS1AjjsEbQISLgWxvzjVzBvXMwDpupFJc4G8uibkZkIHuhu
	 86GtS1FsDOM9pYFxeVP6Zjmn2GVSMleyyeYr9/kklTgW9Uj0990ySke+Gm0i6mGCF7MRs
	 vuD5JaIlK2qdNkAfxVcran7ipuN0slFPpKL5L+s/HF70fZ84iE74QEzwq0nfxnFpKxwpv
	 mfBSoVIL0leOU6mVHENPdjSvZDJz8oRSWxkknJON15acEtGht0G744oMGD2XddID+czQD
	 1aAZ8XFvpWw2bNJz1dzMODElVqq4iNFpqowlOisT70SoW6Yyt+fUPz/aeVejOIVSPCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798818512;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=3M931TLJeelkAFSjp8jsHGub6da24LmE+goKH8CUMB4=;
	b=EDCFn5z1URQ6par5dBupF97tDEJCvT09UNV+qx3hewX874blt6gT+6j4VB97pweqyZii
	 /x116POv0UGN+4C8F5pnRII9I+NcphhUMo5M3PP/kt9G5CM2iZx8tPyKrXIHdz2jppexl
	 Q+L9tkocyJbkF8TQTFfwbUMFVjMh0m3d10y2Zn8izGyNlEj1R/J2T6HnGOCBBPWGbkz0R
	 FYilkvHVAayeTZjIapIrA881H4iAuME1b1pMfj1Im5mEbA0EBCnfshYQLrwwaX2OHQQce
	 GbjuAjjepT0AHC6DXVVzStix+do5EzRcZw6W8xgjIsFzo+SuZpkJxiRvwiKdNi8h4PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mails.tsinghua.edu.cn;
	spf=pass smtp.mailfrom=mails.tsinghua.edu.cn;
	dkim=pass header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=WvVUZtnP;
	arc=none smtp.remote-ip=132.226.202.154
Received: from fraori-sdnproxy-3.icoremail.net (fraori-sdnproxy-3.icoremail.net [132.226.202.154])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C57CA606A687;
	Fri,  1 Jan 2027 15:48:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C57CA606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=WvVUZtnP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	Content-Transfer-Encoding; bh=3M931TLJeelkAFSjp8jsHGub6da24LmE+g
	oKH8CUMB4=; b=WvVUZtnPeR90QBZL7KEcH97geHhmR8J7BEt9DA5zMUeNR6vroM
	JYQCvmKSCb2cSnSG/ylTtO+4+jbJT0TThhuq34WjsvFznzhLBlJbYQlIzfys6IPS
	iH+WgnJHmMPK5c0TcUqRIS6QdjmJhCEH22U83+QOCvphzScjM8lLkkZeY=
Received: from localhost.localdomain (unknown [59.66.217.214])
	by web4 (Coremail) with UTF8SMTPA id ywQGZQAH1jnHyjdrEKFTAA--.55678S2;
	Fri, 01 Jan 2027 23:48:24 +0800 (CST)
From: Pei Wang <wang-p23@mails.tsinghua.edu.cn>
To: Keqin Zhang <2024302183046@whu.edu.cn>,
	Jeff Johnson <jjohnson@kernel.org>
Cc: ath12k@lists.infradead.org,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Harshitha Prem <harshitha.prem@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [BUG] wifi: ath12k: ag->mutex/core_lock deadlock in ath12k_core_hw_group_create()
Date: Fri,  1 Jan 2027 23:48:23 +0800
Message-ID: <20270101154823.6081-1-wang-p23@mails.tsinghua.edu.cn>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <179788209634.243262.4974251892845813877@whu.edu.cn>
References: <179788209634.243262.4974251892845813877@whu.edu.cn>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:ywQGZQAH1jnHyjdrEKFTAA--.55678S2
X-Coremail-Antispam: 1UD129KBjvJXoWxWFy7ZrykXr1DKw13Cr1rZwb_yoW5ZrWrpF
	W8Xrn8tFW8uFs7Wr1jqw1xZa48X3WkGrZ0gr13J3WrCFn8CrnayF1rtF4YvFZ5tF43A3Wj
	kws0vry8AFyjyaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBlb7Iv0xC_tr1lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Xr0_Ar1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Cr0_Gr1UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I
	8E87Iv6xkF7I0E14v26rxl6s0DM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x2
	0xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r126r1DMc
	Ij6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41l
	FIxGxcIEc7CjxVA2Y2ka0xkIwI1lc7CjxVAaw2AFwI0_Jw0_GFylc2xSY4AK67AK6ryrMx
	AIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_
	Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUtVW8ZwCIc40Y0x0EwI
	xGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVW8JVWx
	JwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcV
	C2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7IU8Ma0PUUUUU==
X-CM-SenderInfo: 5zdqwgrsstqzpdlo2hxwvl0wxkxdhvlgxou0/1tbiAgITCWs21LB0lwAFsF

On Mon, Dec 21, 2026 at 07:41:36PM +0000, Keqin Zhang wrote:
> While auditing probe and teardown synchronization in
> drivers/net/wireless/ath/ath12k/core.c and
> drivers/net/wireless/ath/ath12k/qmi.c, we found a deadlock between
> ath12k_core_init() / ath12k_core_hw_group_create() and the asynchronous
> QMI event worker ath12k_qmi_driver_event_work() (verified on v7.4-rc4,
> commit 7cd8495c0f16).

Hi Keqin and ath12k maintainers,

I independently ran into this same teardown deadlock while auditing
ath12k on mainline commit ec4bfec84a86, and wanted to add two pieces of
evidence and a note on an overlapping patch rather than opening a
duplicate report.

1. Earlier QMI events also hit ag->mutex before FW_READY

In addition to ATH12K_QMI_EVENT_FW_READY ->
ath12k_core_qmi_firmware_ready(), two earlier events handled on
ab->qmi.event_work also acquire ag->mutex:
- ATH12K_QMI_EVENT_HOST_CAP -> ath12k_qmi_host_cap_send()
- ATH12K_QMI_EVENT_REQUEST_MEM -> ath12k_qmi_alloc_target_mem_chunk()

Because ath12k_core_soc_create() starts QMI via
ath12k_qmi_init_service() before ath12k_hif_power_up(), a single-device
power-up failure can deadlock in err_qmi_deinit ->
ath12k_qmi_deinit_service() -> cancel_work_sync(&ab->qmi.event_work) as
soon as HOST_CAP or REQUEST_MEM is queued, without needing FW_READY to
have arrived yet.

2. Controlled QEMU reproduction

Since I do not have physical ath12k MLO hardware, I tested this path in
a 5-vCPU x86_64 SMP QEMU VM (CONFIG_PROVE_LOCKING=y) on ec4bfec84a86
using an out-of-tree module that simulates an ath12k_hif_power_up()
failure while queuing ATH12K_QMI_EVENT_HOST_CAP on ab->qmi.event_wq
(with an 80 ms synchronization window). This triggered a lockdep
circular locking warning between ag->mutex and
(work_completion)(&ab->qmi.event_work) and blocked both
ath12k_core_init() (in cancel_work_sync()) and
ath12k_qmi_driver_event_work() (on mutex_lock(&ag->mutex)).

3. Overlap with the in-flight recursive core_lock patch

There is also an in-flight patch on linux-wireless targeting the
destroy: rollback loop in ath12k_core_hw_group_create():
  https://lore.kernel.org/r/20261218164746.3544038-1-sashal@kernel.org

That patch removes the outer ab->core_lock around
ath12k_core_soc_destroy() to avoid recursive locking in
ath12k_reg_free(), but ag->mutex remains held across both
err_qmi_deinit (ath12k_core_soc_create()) and the multi-device destroy:
loop, so the ag->mutex <-> ab->qmi.event_work deadlock on HOST_CAP,
REQUEST_MEM, and FW_READY still occurs with that change alone.

When dropping ag->mutex around ath12k_qmi_deinit_service() / rollback,
keeping ath12k_hw_group_mutex held across group creation and rollback,
marking members as tearing down so late QMI events do not start a core
or allocate target memory, and still protecting shared ag->mlo_mem
cleanup in ath12k_qmi_free_target_mem_chunk() under ag->mutex appear to
be needed to avoid races in multi-device MLO groups.

Not tested on real ath12k hardware.

Best regards,
Pei Wang

