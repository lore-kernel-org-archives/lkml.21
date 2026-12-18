Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797578613;
	b=Rq+jE8M6v4ywMHniHeNU2ZazbsuCRjolajODqGWxGsBMLMwcuSk/59Ihf8wIWraVQH7J
	 3QUDyhWeOmjfJeVYu0LD1fcOUAJPCeqza/drZ3LylnmAI1Sp0ERqlwneOEJBfWZPSmgfd
	 cChtlXB+vrbD95jKGoBH0eDy0stFGVwGX+GMQLx3ByYwQyd+ou9KQjRCGqB0iiLq84aqs
	 TohSbQkAJVQ2rfhLW3rw5hYeo4GSF4ZYdzIsaQ5PgUL/bzzJn1eLHGrTiCRP3yqoryU9s
	 FR8deAsc7hUJnyeynKZxhSa6lIufSGQaREzU/k57TpDyXtzvttbcsU0tJkS5VZ30DKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578613;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=j7klKhy8RbVtQ2BH+odWG22mAyk5ra15PNSLNktcazs=;
	b=vLMCqPEKBCIs6bn05G70TCLwcEyHFvSQiFDRljt4R+sFiWL/Gl9A1ecFScwTwRx9wiFZ
	 xkE6PrFSzToSmAaYTFfMa4R8x4+REYnZKmmTV46ZzwltY0Tcrn70xfRQ0GoxhNQfE4UKO
	 qlov1b9ej77+voGFyxORdh0Wj/wC+VsnQerihXyoCpvdPcSvbL/7xnffRXjbLScGdZqv1
	 zebyZksL3B85FP3sxxtFaqrusgq9SO7qRfeyIJu1wwnICqdpExMttd4Xrm/q0HGbjnHCE
	 MyOT8levKYx3hP6pd3+IDlX3kHC5T79+dUfP3C4SZi7IbCiMJzp9anx1HJEZ1R0UONQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jDRAMIXl;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08C38606A332
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 07:23:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08C38606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jDRAMIXl
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ce1b324c772so923188a12.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 23:23:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797578612; x=1798183412; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j7klKhy8RbVtQ2BH+odWG22mAyk5ra15PNSLNktcazs=;
        b=jDRAMIXlD/awyV0vhRImJZzl9vEFicmFY34cGtwS7nhSQbyibFrMqble+tvWb+fyLL
         DcNF32bCp/G4pwJOKrY5Ny5IOMJYoeiux7HYcqO5mF/jKDPaZXtXVv5sn2fl9XhIl+NK
         pVK3/6ILGRxxUbbBrI3DofdfnqxICWbS5bwt98KSel796Gjrgz0aMnei5Ui5ifvX7kTT
         pR3x3l97CwywMiWGIFLYASr4jAPNCwtBeEV+VHiN8AxojtYIq6+/UJrNqFbAJPCOHgdO
         mk934FDY1JVUKHw21+6s13y/IWe3gwf0uWHXFltvKpBuxh9CNZgUsp+yqiF4RHuHGWMC
         E/FQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797578612; x=1798183412;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j7klKhy8RbVtQ2BH+odWG22mAyk5ra15PNSLNktcazs=;
        b=MACYthwd0TfaNh5x1GtuK1ts/S7QDh3TQeDeFkJRaJjV6MbDQwAyEgrBepkk8X9Fen
         yHgbMj96hWtIrj/kF02LG9jhOLMjI96Bho4kjVeD1cZ3ml6I0wkXfzDHAvS/VZGgzAkt
         z+bXrBIviyRn52TCCUxu4LiUyqPmVTe99QcqS5aWP1Xq/3TrYLD2Uz3adRYpTjhMj2IX
         ZSq7xjBwqVLL4iZXL+Q4zTwZvoWhYFHTzNtoQLjNHeZU1IMhMj1OVz0KOcK4Dcf0ScMA
         0S2g/OdANmvnhnDVoCK8IMGjNzmb15x5JEmB70aeiQ6IdI6qnJGGzZhxHs+iwnyjfrMw
         tvOw==
X-Forwarded-Encrypted: i=1; AL+hErFMOJxEjvu08tpyJLCZsaomv2LQQVEgYTLTgY2z6Y/w3Rbzxpgitm8MWIh8VQvm/5/wlUyyO5I1uRxwt3s=@vger.kernel.org
X-Gm-Message-State: AB4q+uFlIYSbaiI7Ra4o5HRAdFfCJNEdTdNZ1gk9jEaps9thQud8c9yl
	yPCM/6sjkNIPE/8dfx6eVFBFzNEqLlfYTsDNuHwuFhhE+EOLZ1csqlyt
X-Gm-Gg: AZFdTZemmhml/nbfezwQfgC4Jrt8CngE7F/DlOrCKJHJbEJQoPhut3zBckE8Tuw/4MU
	Bt0auvCfI0651IXM9hKMxtnlYW4xnSChGkaITT+0aU5vbRmEDiXCP6U04KaRF86p3Asa5xhjKzW
	wp5kZ2xueGL8k0GExrR5BDV8HrTLkuHjFdxDkXqRaVDXODf/AzAtTW9yXOmQXd2GiBuu57VMkPl
	AVq61jXsxSququGJ9VxHrRuaNIgzfAY1/ZKHSXQavISiFimuamy7DzG7kx4eLF/qtzjikAKEgo/
	W7ckCtIb0KiDzpFeKt0VJJ4mw+SXzbu3ZWlD87Wu1h78f7wlVwKH1gqrJYckgRYNppQ4ARKNq6j
	Q5Un/vmWC6bSCDdootuD23DVf7hNwsqYHUMBVEGoBX8OBXpl/zsbvLELc2RYgeqrxx9OlBTiBDI
	AUen3KokZxKRlSgcUyetXfenvWBpkLHsuikp6ez4JzmDoz1U2PellhteqCXKD0pivzLfS4VxECp
	iribXYYipv8g09j+wmVpuFfjsgyXsPKdb5IDRsvfSSX5yGi4TSVANtISzdhUxqz25iAQJt/Q0kx
	iMB13zCY00A5vNd116twlUxKVkUm8yBr3uHhfGTQZuIeQozfq1Riq2sJ/HJjXjAtR52EI+EnVuz
	kNM1ewEBqHz0IqWbHh4MgtxDbuFFdo8oTd6uEuXw+VgIn6NyrasVXRxbxGHFuHOrUERc=
X-Received: by 2002:a05:6a21:8a92:b0:3fb:2086:9060 with SMTP id adf61e73a8af0-429e85a8b97mr5051646637.12.1797578611750;
        Thu, 17 Dec 2026 23:23:31 -0800 (PST)
Received: from [127.0.1.1] ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3dae6372esm7945754a12.7.2026.12.17.23.23.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 23:23:31 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Juntao Hu <hujt25@mail2.sysu.edu.cn>
Cc: Tiffany Lin <tiffany.lin@mediatek.com>,
 Andrew-CT Chen <andrew-ct.chen@mediatek.com>,
 Yunfei Dong <yunfei.dong@mediatek.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>, linux-media@vger.kernel.org,
 linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] media: mediatek: vcodec: avoid dereferencing
 unvalidated vpu pointers in IPI handlers
In-Reply-To: <20261209192802.65789-1-hujt25@mail2.sysu.edu.cn>
References: <20261209192802.65789-1-hujt25@mail2.sysu.edu.cn>
Date: Fri, 18 Dec 2026 15:23:26 +0800
Message-ID: <179757860666.3168229.969475411157155499@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Juntao,

I was looking at the same IPI handlers and saw your series on the list.
Your two patches cleanly fix the immediate unvalidated-pointer
dereference and the missing common header length check, so I am holding
off on sending a duplicate series.

While reading vdec_vpu_if.c and venc_vpu_if.c on top of your v1 patches
and testing them in QEMU (KASAN + lockdep, using a virtual firmware shim
injecting late IPIs via irq_work; no physical MediaTek hardware), two
related lifetime gaps still remain in the driver:

1. Stale ctx->vpu_inst on init failure and deinit:
   Both vpu_dec_init() and vpu_enc_init() set vpu->ctx->vpu_inst = vpu
   early, before mtk_vcodec_fw_ipi_register(), vcodec/vpu send, and
   vpu->vsi validation, and never clear ctx->vpu_inst on error paths or
   in vpu_dec_deinit() / vpu_enc_deinit(), while codec callers kfree()
   the containing instance.  Because ctx can remain on dev->ctx_list
   (while the V4L2 fd stays open after an init failure, or during
   fops_vcodec_release() before list_del_init(&ctx->list)), a stale
   pointer still matches ctx->vpu_inst == vpu in
   vpu_{dec,enc}_check_ap_inst().  Under our QEMU harness with an
   injected late IPI after failed init, KASAN still reports a
   slab-use-after-free in both vpu_dec_ipi_handler() and
   vpu_enc_ipi_handler() with v1 applied.  This demonstrates a gap under
   the injected late-IPI model; I have not established whether physical
   MediaTek firmware can deliver that sequence after failed
   initialization.

2. Validation-to-use TOCTOU after dev_ctx_lock is released:
   vpu_{dec,enc}_check_ap_inst() drops dev->dev_ctx_lock before
   returning, so a concurrent vpu_{dec,enc}_deinit() + kfree(inst) can
   free vpu while vpu_{dec,enc}_ipi_handler() is still accessing it.

Because mtk_vcodec_fw_ipi_register() and mtk_vcodec_fw_ipi_send() can
sleep/wait for firmware responses, a spinlock cannot simply be held
across initialization or deinit sends.  Closing both windows cleanly
means coordinating four pieces together:
- publishing the instance before sending INIT;
- synchronizing lookup/validation with full IPI handler use (both VPU
  and SCP map_dm_addr() implementations only do non-sleeping pointer
  arithmetic, and the handler runs in IRQ context on MT8173);
- revoking/clearing the published reference on every init error path and
  during deinit; and
- ensuring any in-flight IPI handler has finished before the instance is
  freed.

I also noticed your recent MDP patch replacing the raw ap_inst pointer
with an XArray handle and holding the XArray IRQ lock across callback
lookup and access [1].  Either a similar handle/IRQ-lock scheme or
short dev_ctx_lock-synchronized publish/revoke paired with holding the
lock across handler lookup and use would satisfy these constraints.

Two small side notes while looking at the error paths:
- Using dev_err_ratelimited() (or pr_err_ratelimited()) for invalid
  length / invalid instance logs avoids console flooding in IRQ context
  if firmware misbehaves.
- handle_init_ack_msg(), handle_get_param_msg_ack(),
  handle_enc_init_msg(), and handle_enc_encode_msg() cast data to
  larger message structs than sizeof(*msg), so checking per-msg_id
  lengths may also be worth considering if you spin a v2.

Would you like to fold the instance lifetime synchronization into a v2
of your series, or would you prefer a follow-up patch once your v1 is
picked up?

[1] https://lore.kernel.org/r/20261215155953.95829-1-hujt25@mail2.sysu.edu.cn

(Note: analysis and QEMU harness assisted by AI; all code and results
reviewed by the author.)

Regards,
Yaohan Li
