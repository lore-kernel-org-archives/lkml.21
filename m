Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.105
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797863597;
	b=ejW+DeG3WD2Ac0mKgdR3Qvv+V8/nWXWdn7Qr0x+STdT1qpCrB/1/dnqTRhydG+sdK99a
	 RWKTUoXaFJonJt5XTefxPpL2y2CpqQZ6GWHQd8iiE+yfh+vO4r5tn85xL8pQiRikfRirt
	 Z/25XpxUSgIR/VBx8GKXXcCSQNVqrhiw4EaN2O5ossgih26+AkYLGF+abeSU/Qekal2u3
	 E/6Hn19ERAV2ZowpDuQi04ZeoW50Y7GRp7762NVXC2emrEn24Vd7pGuwK0G785/u+DIEa
	 3Vxytq7VC7w80XepPtgJl0cq8D0LrX31GrH8GAd2AnD5njryuJSJGZ7fEr6XfsccXKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797863597;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=BLLauZ8cRIr8oxo/Moz1/Gv9+DfW5W24+3aFEpVTt3o=;
	b=pd4wZy4M4QzO0gErKUYaxo4jZqxVdCLXVuhAVW2tquCLiOgkvfDGiCicVgUaQyDxbTIB
	 YPAbSZHmy1aF0JRk2doECwY+Se460x0re1WFAexorGgUttea+6nhUjqx6KTK6gmHzTVJH
	 3TKDTzfZfFYKjWJWvbePMFffwYUqzNKo95mKAF0NYFpK5e9nFBHUt7Tpcxvrcyd6ZHX0P
	 2DBI+4/TZAL203qNgwVMsvwp66F63aLuqu+JhR8kuBzDg0mZJUgxvdW5Rt0lt3Amp5ZSp
	 39Rwt87m8tr2mrrRtTvTq4ZfxmVg5pP0mX4JKLzrT3OqA5UrfCvCmeTnciE8hgD5l7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=empyreal.works;
	spf=pass smtp.mailfrom=empyreal.works;
	dkim=pass header.d=empyreal.works header.i=@empyreal.works header.a=rsa-sha256 header.s=protonmail2 header.b=I8MQm8lE;
	arc=none smtp.remote-ip=79.135.106.105
Received: from mail-106105.protonmail.ch (mail-106105.protonmail.ch [79.135.106.105])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14A61606A685
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 14:33:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14A61606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=empyreal.works
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=empyreal.works
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=empyreal.works header.i=@empyreal.works header.a=rsa-sha256 header.s=protonmail2 header.b=I8MQm8lE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=empyreal.works;
	s=protonmail2; t=1797863593; x=1798122793;
	bh=BLLauZ8cRIr8oxo/Moz1/Gv9+DfW5W24+3aFEpVTt3o=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=I8MQm8lEvKA0/7wve9pqC1w9iI7HyaxO5MWuKvZVl89IO4yqgxH8e9GaNYdlz7UMB
	 Zv7Xncmq92EmT5riJSc//UWXpGOph88tu6jZ5qc2DtmKqRqQAJz6Tdzsi8XOMeJn8m
	 wCAbNk64R6heTirOsaRH7/D9IhMGf+uRVjbetE077s2LBde+sT+2jT8yQrADsBp8JX
	 NagKNYdWjnFG7pr+86FSdJN1jCOg3VPOQvsaCESwCJOWOOUsJELnIh0qd/5NDevFu3
	 03Tp6l4R1WvLGHExx6xfcJigja5ON+Ixc2OhGSE6lPKNhT5qGvKVUc9ua6NSw/39EL
	 GYzQlwN2BL7CQ==
Date: Mon, 21 Dec 2026 14:33:08 +0000
To: Lizhi Hou <lizhi.hou@amd.com>
From: Andrei Rusu de Castro <arc@empyreal.works>
Cc: Min Ma <mamin506@gmail.com>, Scott Boudreaux <scott@elyanlabs.ai>, Oded Gabbay <ogabbay@kernel.org>, "Mario Limonciello (AMD)" <superm1@kernel.org>, dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [BUG] accel/amdxdna: Phoenix NPU unusable after a TDR, and unbinding it then deadlocks on dev_lock
Message-ID: <20261221-amdxdna-lizhi-v1-retest-4d91a3e8@empyreal.works>
In-Reply-To: <63cc3260-1b59-978f-9ba4-bdad256903c1@amd.com>
References: <20261125-amdxdna-tdr-dev-lock-report-3b8e51c2@empyreal.works> <de5658ab-a8e4-5ef3-26a0-b7e56058f785@amd.com> <20261213-amdxdna-drm-misc-next-retest-7f4c91a2@empyreal.works> <63cc3260-1b59-978f-9ba4-bdad256903c1@amd.com>
Feedback-ID: 182420409:user:proton
X-Pm-Message-ID: 513cd41fc55fb4981ac5a8d93a9321430f11600e
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 02:29:15PM -0800, Lizhi Hou wrote:
> I just posted a bug fix and it might be related to this issue. Could you
> try and see if it helps?
>
> https://lore.kernel.org/dri-devel/20261214221922.1317222-1-lizhi.hou@amd.=
com/

Hi Lizhi,

I tested your patch ("accel/amdxdna: Abort in-flight jobs after the
firmware context is gone") on top of drm-misc-next at 078561e859fc on
the same Ryzen 7 PRO 7840U (1022:1502, Linux 7.4.0, firmware
amdnpu/1502_00/npu_7.sbin 1.5.5.391, XRT 2.29, tdr_timeout_ms=3D2000).

- The <=3D 5 BD stall at XAIE_IO_CUSTOM_OP_TCT still recovers cleanly
  (timed out at 2036 ms, runtime-suspended cleanly, and subsequent GEMM
  runs passed).

- On the > 5 BD stall on S2MM_0_START_QUEUE (0x1d204) with a second job
  queued on the same hwctx, your patch visibly keeps the pending mailbox
  messages and buffers alive across aie2_destroy_context_req(): both the
  timed-out job and the queued job now complete at 7115 ms (the 2 s TDR
  plus the 5 s MSG_OP_DESTROY_CONTEXT wait) instead of ~2050 ms.

  Even with the buffers still mapped, MSG_OP_DESTROY_CONTEXT times out
  with -62 and SMU power-off fails with -22 until reboot:

  [ 7207.374140] amdxdna 0000:65:00.1: [drm] *ERROR* aie2_tdr_detect: TDR t=
imeout detected
  [ 7212.430143] amdxdna 0000:65:00.1: [drm] *ERROR* xdna_send_msg_wait: Wa=
it for completion timeout
  [ 7212.430297] amdxdna 0000:65:00.1: [drm] aie2_destroy_context_req: Dest=
roy context failed, ret -62
  [ 7212.430387] amdxdna 0000:65:00.1: [drm] *ERROR* aie2_hwctx_restart: Cr=
eate hwctx failed, ret -19
  [ 7218.391417] amdxdna 0000:65:00.1: [drm] *ERROR* aie2_set_runtime_cfg: =
Failed to set runtime config, ret -19
  [ 7218.391426] amdxdna 0000:65:00.1: [drm] *ERROR* aie2_runtime_cfg: Set =
type 1 value 1 failed
  [ 7218.391429] amdxdna 0000:65:00.1: [drm] *ERROR* aie2_suspend_fw: Faile=
d to suspend fw, ret -19
  [ 7218.391432] amdxdna 0000:65:00.1: [drm] *ERROR* aie2_mgmt_fw_fini: Sus=
pend_fw failed
  [ 7218.461445] amdxdna 0000:65:00.1: [drm] *ERROR* smu cmd 4 failed, 0xff
  [ 7218.461455] amdxdna 0000:65:00.1: [drm] *ERROR* Power off failed, ret =
-22

So the early host buffer unmap was a real bug to fix, while the
remaining hang on this stall looks to be inside Phoenix firmware
1.5.5.391 not servicing MSG_OP_DESTROY_CONTEXT once an op stalls pushing
onto a full S2MM start queue.

Thanks,
Andrei

