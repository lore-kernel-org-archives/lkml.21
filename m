Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796415827;
	b=BskUTjUCKwv2YEVSXteqsRpbuIAqyn9R7hdOeZyPa1F0JEItVr72jk0Qyt8n05nicN5H
	 C6NIQcmJHKunuTmLlbN3OY8znO3eu8F49mSHefM1KFJONiHxkLrUs7SgqK7oQzR62ntLS
	 r1U8sDTTwcEjQSQ+hQhpU6UIA1z3LyT6hoB7QxbpKTsIboaMskTTi9rp3RjjWPv6cZpqM
	 zChXA+vl21UmqwpG94st4qNqxE96YHybHbpmGCnCDPrg/3FZ37ugE5/Cgd6K/Ljdd2s2S
	 nmF/dvT/UvtliJzeW4ItVRnRy0VquHmUhmqzSCVf5HgFK2h3Ag6h/X0jI9OoG7Spawg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796415827;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=o+7frq3YTeco5ndla6TBwTy5OyrgPno+u5rojh8eNwk=;
	b=CLJyhWc069SqzxuTWcxlBXe/s2UvvHeGCrMk66IAK7cDb+iJX69NG0bq52UTx5KpQnKv
	 Wr3yw0guMm8zYFJf4pKZTg+TOjsdSVuDCyDwGckKMV5ScMvachphzr3tq8SLWX3GpD/PQ
	 JR11F1sOUkfSG8wCahpQknzPW2cxy3adiRHy/wdNsigJqZ2mIZpMBxejz0efNIOujGbFh
	 aVCp22FbMU/2FOfaUaxdk7ppSmyvGqxclAusSUoGQ/vb1yS1Q4kc1ornpv3Yv2mX5a0vY
	 75EN8fxFHoI2abh35BeRtrgscpFp72tEZkUBKkRszOV3SGJdWevS2O9iGWQK8wYgDFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dzbot7l3;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABEA8606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 20:23:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABEA8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dzbot7l3
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38699cf08dfso1764751eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 12:23:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796415826; x=1797020626; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=o+7frq3YTeco5ndla6TBwTy5OyrgPno+u5rojh8eNwk=;
        b=dzbot7l39lrMRkxFGPzOsT3YtaS06Mhb2a/xdy4MDPGBuBft/2/JgiPEU0jNSsDjnJ
         iJ/zbTnVMx7lxQsqDDxxD6M+EU6g1AcAThmnqTII+uLXOlJTnlvw8bkvwe6ifWOo9xnJ
         Q9qr4oLlN7khauKhzE+kpsgj/Eatvg1r84NUbHiBHRD6M8WK4sVeEzWb47ciou5Ck3qU
         VcGrzA0HqL3n9zGIeUmnpFvDI3yn+pmRsYzhmNzgNveRqY0P1re0WlAUmOsAHd5vN4NB
         BGeYYVOhfqs6i+GlCXPHzkCo2ggWSRjfGiERIF0KXLgcTkz9YQ9BNugaaqnAqM1RfjJR
         Q/dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796415826; x=1797020626;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o+7frq3YTeco5ndla6TBwTy5OyrgPno+u5rojh8eNwk=;
        b=AyFsTg6nMjIDnfRMdQt13M3tYs1rHvUtwOMCpqPolBZQKBgHH8jc3v5j1M7bViVVUJ
         kIc1YKiY6N5bGsa6tIJkFWW6FHzYRMFrQ3t9KxgJaD+rZHNAUtakxIygQspFkVJH7XGh
         MYaOM8j2s0N++3ygjUbGvmbmgu180+p+ky6kS6keNxlbxQY65I0XLNmrQg/frhh5JSMb
         GIZgsWyBxxq+ok8cjxWy1RAB3PUTKmEokRVEhF64qsaNKcAUD2jQFysgwegYq/AjcACH
         MtyURBEJ/+C+rdrMI1j8V7OKTYYk1KD7q9dc7DOO6EIETUENvIv54OQddSBGe+s6nP3S
         Mh7g==
X-Forwarded-Encrypted: i=1; AL+hErG/ZpEF1h0ib/GQQ8Jfhy5sG1I2tkFwCfXmRFDB76lcqmoy8OcqXASAoF6+I7sZQErYnMbrT/BqQOGohjg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHw8gpk9E7Z2d3TnRDPJyEJOOeng9k496zGf/I4PPKM/vjFTtFN
	xB8qF4mRk+8Fvsq/RHzqgBkVbZLXXwaVULKv7feXlAoqCyz8oicK+bHk
X-Gm-Gg: AZFdTZfPpAMxZ3FA/4XNXSskpFS++Mda/GWQhmqGsoQ+DNHt6xoYkGdGU/7/p3eRwDD
	QZA3hFONmNCdMEoc+z0mIs2oHcVEbtAfVkqdZkkLyYtIZv08ER9V+RozdWNbrat4GCsbBpm49hh
	ASpUwgjAQUFaFvOLotPlrKIKubiAPC0YZRVsebwiFJR/6kSH1O7ggB143U3Og/2OZT7GOk+n7zZ
	NKwaiPbtZO0mN1rcCdmOa7o0tvrcvAoZFBfrQMgxo7uich+HxAfD27n78cUr6dvzDTH2/0xd6+S
	5/XDl7PRWK9Njj9mRqWG6Ed9S8bdd1ruNpwCadFPGTBbnEMcOCttl3hL9ThPTKuKsaBilSFq3fI
	k4dcnywZTspSdg6kbBmsOM400EtAGTMSRLoD04k9VJrIS0G17cESrJuNDGbAAON3lIdaHl8pV63
	+3oJAhiejrfJ2bQmujusCbAw384Ypc2ZNlYRsGkkXnlB0SFTjhsIBvwMBitsOSxPLjisuchRrxA
	PZ4FxcKX++pugMUAGy64j48Lf2PiJ+0BMZUcVCdKYmC/BZ9uGinPqBrQOQELAdgYrV5BwfBD13O
	Hfi06pYIcll6PdSLd7U4dtLlLWKeSkaP6r1U
X-Received: by 2002:a05:7300:fb8a:b0:36c:b7b4:407e with SMTP id 5a478bee46e88-387521455e9mr3754582eec.22.1796415825543;
        Fri, 04 Dec 2026 12:23:45 -0800 (PST)
Received: from DESKTOP-NM9EKIA ([2001:e60:8509:32cb:87b:3644:198f:9c15])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875222ff7fsm11037749eec.25.2026.12.04.12.23.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 12:23:44 -0800 (PST)
From: Joonhoe Kim <26rote@gmail.com>
To: andersson@kernel.org,
	konradybcio@kernel.org
Cc: suzuki.poulose@arm.com,
	mike.leach@arm.com,
	james.clark@linaro.org,
	leo.yan@arm.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	jinlong.mao@oss.qualcomm.com,
	tao.zhang@oss.qualcomm.com,
	jie.gan@oss.qualcomm.com,
	jingyi.wang@oss.qualcomm.com,
	abelvesa@kernel.org,
	linux-arm-msm@vger.kernel.org,
	coresight@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] arm64: dts: qcom: kaanapali: Mark the DCC TPDM as failed
Date: Sat,  5 Dec 2026 05:23:41 +0900
Message-ID: <20261204202341.1456-1-26rote@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.5
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On the Lenovo Y700 Gen 5 (TB323FU) with recent firmware, reading the
CoreSight ID registers of the DCC TPDM at 0x10003000 hangs the bus. The
AMBA bus reads them to match a driver, so the boot stops there and the
watchdog resets the board. Older firmware on the same device allows the
read and returns 0x001f0e04.

Set status = "fail", as shikra.dtsi does for its DCC TPDM, so no AMBA
device is created for it. Boards whose firmware allows the access can
set it to "okay".

Fixes: f73959d86c15 ("arm64: dts: qcom: kaanapali: add coresight nodes")
Suggested-by: OnickerMeow <277483795+OnickerMeow@users.noreply.github.com>
Link: https://github.com/joonhoekim/tb323fu-linux/issues/9
Signed-off-by: Joonhoe Kim <26rote@gmail.com>
---
Changes in v2:
- Mark the node as failed instead of setting arm,primecell-periphid to
  0x000f0e00, the ID that commit c8ea5f41b421 keeps out of the TPDM
  match (Sashiko)
- Drop the dt-bindings patch, no longer needed
- Link to v1: https://lore.kernel.org/all/20261203145953.1889-1-26rote@gmail.com/

 arch/arm64/boot/dts/qcom/kaanapali.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/kaanapali.dtsi b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
index 132577d540bfb..aa42f236a6926 100644
--- a/arch/arm64/boot/dts/qcom/kaanapali.dtsi
+++ b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
@@ -4768,6 +4768,8 @@ tpdm@10003000 {
 
 			qcom,cmb-element-bits = <32>;
 
+			status = "fail";
+
 			out-ports {
 				port {
 					tpdm_dcc_out: endpoint {

base-commit: 799dd936553182df5770dde7f38d94c8337df75a
-- 
2.53.0

