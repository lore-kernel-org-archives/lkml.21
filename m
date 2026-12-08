Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796740220;
	b=5hcJwiHMiMQ/w4ORUHI/b1dximBslpfA1p/v5V8bX9nxJSb1IPp0ZAI90JJOks8tJrfL
	 6ZEipOWDr/mYTAolSsFqUW6yaY77V8Qe7Ol1ZEOFk1KCihwPd3GQbeUfn0UR2lObHKQZ4
	 IvWrd4iCy2f3heIvyVqNHQBSZUtLFqN0qbUlHW1Yj/gzTTDg4gXHKJ2FQqc7Y1cva7szW
	 p+9x9ufMKYhWd6Ipc5COSO4Ppr4vvs1lCG31RYfBgvMFVxZTKowWHeSTxXM++HdSb7SsM
	 h8jODUT9RFRJ0qcI8xEv469/8/4nmqC2Y8qiEjrd6Swwh20tZnkkbCB4Bi9TihK6bYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740220;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:From:To:Cc:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=/6zKHnzSNwjUgru5DPqkHmqvEpI9nPf6bhyrsm8denk=;
	b=y/Ftkl6tUPaIPH5Gcphb2RURB09ItsrjYProXnvj34tlssAJQVdqMIibbg111A12f/Gp
	 EXKghRQ21W488ikEO5T9MI5w6j2wfyCZhQx9WqIijvI0Y7mFoaWmyBbpoHniHrFhORQOs
	 EYGgUZkpyNLJN6Rtq310Kz8aFrdJfxeXMJYp4FW16vzPguVvrvg+6a7RHXkUUHXqFe22J
	 Cggq0YVLGTuL0lX08CGb4jo6E2o0yRJ4aY0spZWtfB1ETFjw7ss5//iljIZORf5IMyjPW
	 JeVdwZ2vrjv/iEWXQcq+AH0gjRmP6hV1Y7Y5Cjb0OKaKZKFnrgwyD1CiRjCWxFqFkHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y6zubu2D;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC1D0606A33F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 14:30:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC1D0606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y6zubu2D
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8b2382bf051so2582448b3a.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 06:30:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796740219; x=1797345019; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:subject:cc:to
         :from:date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/6zKHnzSNwjUgru5DPqkHmqvEpI9nPf6bhyrsm8denk=;
        b=y6zubu2DzDsE+Ly4EGFvJe0s6McQUzGxsq/PulB8Hg+RHvNZLF4q4XoqOF7/pe5DzU
         CiQC6mEKrWhQAHUW8RHR3l0lM/NQ6Zfdlx0GqUPSg1XLF5uxoDT4Ijp6G6IlSR/2vw9/
         IQ8MGmL3755s7uQNx7NO1dXZx48wsHfJUknKSWIGCeokMuNGB1f244IKrFNUkDdEJQYc
         T/0+MxGqURz+lvamaojMoFe7ZRYuxPX0LXOED47cy+vW9MnS54HoqbdRtTW5lhj3SmtX
         a/mmhRaY6NNcKRF7oOziRcekF1cTavF+zPghr4OU4T5MyNXRRNGfPr+yq/T6tKxe5vqq
         Kjjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796740219; x=1797345019;
        h=content-transfer-encoding:content-type:mime-version:subject:cc:to
         :from:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/6zKHnzSNwjUgru5DPqkHmqvEpI9nPf6bhyrsm8denk=;
        b=zRD0ARBAPhnmZ10I7mZD4Qnu4oFI4Ek1tJ/9Qhz9Ap4El8lAYxy4b7gUQhSslE3AMd
         etYae76r6164+sroFxlMMdLq0MbG78+K849IRXwYyKik91ACx9SEp7rovBx0XSxv12MA
         vM57Osqyfc/tP01Ufig2UNAPe3sUDbu4i/ITtxEpyG3A8/EW5LVlfOp07rzboMcQIFL3
         yOVhr1c2/MbXQD03OTnYlbUVobBQ1bZgjUVelgBoCI1hmm21vHS+nDClKpHnoUcwbgTR
         DK8dN+PhJX8catE5cbrygnCclW8iXrIQ2oT5sI7pcwvt6ceGFsSKMvVQAL1/kEwLS9qx
         ruAA==
X-Forwarded-Encrypted: i=1; AL+hErEPaeqTePDpl4CkvY9zB8Dq/9K5NWZtitHxL1XlXPYsExnw53z+3rCTwW6/IPjgyDUw5a0tRQE0+pWL5ds=@vger.kernel.org
X-Gm-Message-State: APuU4Z92Eqmve+a4gdhJv0MCcH16yqZF/lJ9XyY1gEic8FD7u2z7a9Sq
	+tPa/AFZeTh5OARQMt+jintdwqMlADUIKSmTbkU596mxMo35X8UUCpT3
X-Gm-Gg: AZFdTZdoS71DwvQ0OKtLcUjEw1A3htsIvkcVpPn61Iabos+nzVAkztSoGEDKxnq3ytG
	jKdJPLS7QfP8NLTFn7MOuHFefgIoz3Ry6PVT0phbL9t9CEyPznEuzhIPTNMyeMP8JKDPGkStFZE
	2Om/tX+Q3UKH/xTXDsTo8ilntYvsD0CLu2XdEWXWDm2EjVgyblS3HeBpaJOZ8PYg+IP3UaVP++f
	ukyBDnPQBIU2uBl5+jaxsHP+UknA76LQhPRJcItXSSSSGGoljJA5fHJN8FKieUA7dCVXWlkJWg2
	EhDKAtdBabeBKFRbAf9YTTZxwNGFyAipWZVevGH2+iwAgKROb2uk5H2dhf0BA32RnRZSIzi2VMd
	7IXrftXY9BYmDhhbGIJsyHIyoutFrn7AcMttKuE/TtbNonh76dQ4bMg5KNszFc0B3IwxK8nHoQ+
	DE6PPn+Hb0jPSpGGdtfgqmZO5L7gaCalAfFVLIS8N0pjRRfs0yI4a7FN/don2ZrrzmmeqQUEgFK
	HCJhi/w1JmF2H9Zu+NDHYNqy9HsmUVV5honfbTEZ1tY7evLRsnPfSFauGFeI88mAQ0AYRL8ROP8
	IhqoYh2vOAYFYQ==
X-Received: by 2002:a05:6a00:a256:b0:8b5:b676:4a90 with SMTP id d2e1a72fcca58-8de2a98ee7emr11856903b3a.2.1796740218688;
        Tue, 08 Dec 2026 06:30:18 -0800 (PST)
Received: from [127.0.0.1] ([81.88.147.213])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de12eb05d3sm8068242b3a.38.2026.12.08.06.30.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 06:30:18 -0800 (PST)
Message-ID: <6b18147a.0b417f4e.2cb6bc.e17f@mx.google.com>
Date: Tue, 08 Dec 2026 06:30:18 -0800 (PST)
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>, Srinivas Kandagatla <srini@kernel.org>, Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH] arm64: dts: qcom: sm8250: make the ADSP remote heap no-map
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

The ADSP FastRPC remote heap is described as a reusable shared-dma-pool,
but fastrpc_rpmsg_probe() hands the whole region to the DSP VMs
(qcom,vmids = LPASS, ADSP_HEAP) with qcom_scm_assign_mem() right at
probe, without allocating it from the pool first. The CMA pages stay
available to the page allocator for movable allocations after the
hypervisor has already revoked HLOS access to them.

Once memory pressure makes the allocator dip into the pool, the first
CPU access to such a page (e.g. folio_zero_user() on an anonymous
fault) stalls the core for good: it stops taking interrupts, including
pseudo-NMI, and the other cores pile up behind it (RCU stalls, "SMP:
failed to stop secondary CPUs"). Nothing reaches pstore.

On a Xiaomi Pad 6 (sm8250) this reproduced in 1-3 minutes with a few
browser windows open. Bisecting by disabling DT nodes: all DSPs off ->
stable; ADSP only -> hangs; ADSP with its fastrpc node disabled ->
stable. With this change the same load ran for 2+ hours, including a
stress-ng vm/mmap/madvise/fault/futex run at load ~55 with CmaFree
down to ~2 MiB, without a single hang.

Make the region no-map so it is carved out of the linear map and never
reaches the page allocator.

Fixes: 531ce288b6dd ("arm64: dts: qcom: sm8250: Add memory-region for audio PD")
Cc: stable@vger.kernel.org
Signed-off-by: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
---
The same pattern (reusable remote heap + qcom,vmids) is also present in
agatti.dtsi, glymur.dtsi, kodiak.dtsi, sm8750.dtsi and talos.dtsi, while
hamoa, lemans and monaco use a fixed no-map region. I could only test
sm8250. Should fastrpc instead allocate the pool before assigning it, or
refuse a reusable region? Happy to respin either way.

 arch/arm64/boot/dts/qcom/sm8250.dtsi | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sm8250.dtsi b/arch/arm64/boot/dts/qcom/sm8250.dtsi
--- a/arch/arm64/boot/dts/qcom/sm8250.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8250.dtsi
@@ -867,9 +867,8 @@ cdsp_secure_heap: memory@8bf00000 {
 		};

 		adsp_rpc_remote_heap_mem: adsp-rpc-remote-heap {
-			compatible = "shared-dma-pool";
 			alloc-ranges = <0x0 0x80000000 0x0 0x80000000>;
-			reusable;
+			no-map;
 			alignment = <0x0 0x400000>;
 			size = <0x0 0x800000>;
 		};
--
2.47.0
