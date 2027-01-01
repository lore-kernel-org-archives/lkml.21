Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798825653;
	b=EfE92bsVpgj2HiIJTQT2qXXbzWFprMZe0zUNk7P+VS3qSuCNG+t+IS8F30QKOBwhukHU
	 B+Trd4v1viMifH3gKyagKelE3c8PANNp9sU7lWlp945Fpn3nhOZZwePClCUvOiKOnZ29c
	 f+r4DLM+PjclkNRv6o5gccHb0qjTscZ2xFnjmwkVFRlKib/AcR9Jb/8TrJYUyknbKtUML
	 fYp9qU0bzVMqCGB6nuI16Ith9L1WliGZfn9pzWNsGCph/qCih0a4DZywq0tdYSGxuNsKr
	 Mc1c9TJhGR+9C/RcL/abh1anI2BuvfYLo6VbaAXvgQDjD/XJnT+bk5+Dwo2hdGCkivw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798825653;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=BNbysCFqb5qOWt91wLzlXbotc7TCn3Qwr9AfaCKWymE=;
	b=vGDq5/8nNEmR9XF2VrUNFwO3V8dN+5YA5Efcj1ZNfnKWTaINiOwBhT60WkcZbZrKeWU5
	 DCTiuT8GuLc5lP6bE9+7sSVFsVCNfJQqdMjOx10ZGstxDlkMmuzBZ/AOATobqeN4lhAPD
	 IJbZYFx6w3apdXsx10aYg99oHJM7UzfOJYFGOHDcMSPKN/fR+kNd7pk5fi5Ps/yJGgFqz
	 qVq1YZyYe5jZ/wkIyFlTtkCnqeuEK5xfhoVALpTJeusDQ2G9gx4V0QCNFV1hb4xFm2RHd
	 /DeTDmxGHQ/wuT9gEOfhSNZo77mWSsClA+gzoTcbDAN68LBuYQbGx6xHbGLH322ytxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZrReXMHO;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BBAD606A686
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 17:47:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BBAD606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZrReXMHO
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bf4883872eso8450225e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 09:47:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798825651; x=1799430451; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BNbysCFqb5qOWt91wLzlXbotc7TCn3Qwr9AfaCKWymE=;
        b=ZrReXMHOAGtT1rbZOzrf4cF02fnMHFceKT1WKoY15i6heI4ua6nb76SEGj/20Sv3e4
         wzEJUnohocheucPklVRmPrsswt08qnl1KXdm9dP3eo/dkqKu/fmQLz3buBt5E8y247XA
         qVKpmc+R0PaIIxYlTQ3lCK/lDWIT7f3SnKcbLD1s0j/4C20Zp4zy3FVJ/3ydl/Xx46z/
         MEl+hd7FWRViauWMU6ySLppXb1aVp2pZzgvhlZGaBadz7ZabtpyxB3TPGH0yyPqYAUNS
         XsfNSBDvQOqkQpAaOgbiv6PjIWRQ5aCpsh87crPGTzzPoI8IfLpBHSQ0XPdguvxcxzAP
         jlCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798825651; x=1799430451;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BNbysCFqb5qOWt91wLzlXbotc7TCn3Qwr9AfaCKWymE=;
        b=l2JSJEdnawGFhNg43e7EX9etaJst009D3oZ5f+vJ7X8uFmwJVxH+bbUtmKC1K4XTmq
         3W/XWFkkNcAszRqrLnRsEbY2BssbiuWAp9Hfi943T4WCPS6LGwtPF9VyhcMByfGnSagX
         RVoPjcrZSaRrDMClwVHTt1y9Q0Rh+oiR1brfo/mGtd3QJ/s2MiLiycSrqMxKUHOl0M4O
         82ECIj0BirsAcZK+cRTNmhBT77dErUHqJ4kRIcUjsQMnS5+AwQPKi+CQzZ0HaMIl4ibp
         Sd6s3o84EEpqFnsJA3Lvbj6aMj/L3d1z7T0J6iy507UnSsqzwu8uTTED3sogKEe3dQxM
         XrSA==
X-Forwarded-Encrypted: i=1; AL+hErECHW3nwY1d99VFWj8gYLLhMsrulqYLAvNLr3pBQ+9HeWq8BjUw/nx+LXFxBceTsB9XbmvNTMwPZBaFOXs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEgiML8fTkSnDbnmNG/yu04+CwbiK2xoaPN9TL38i6lT+ril1yX
	cB69ljuiLdVhRyDqoFCaBSdOfrpo6TV6Pl6laAvssJZl+gP3oXksPlhy
X-Gm-Gg: AZFdTZdccx5rF/Bhg55OjZhHSYScRnundfuK6DQhOoeC/6Brbrul1mW6pAvwCxYnLad
	HbCetAR/S5uazJjmEdN7daG4kYr1g3YvJ17rG4N5Z/OVlz5AGh0s3SArf2/TkaVxwZJfcRZNRHl
	lC0Hf7mGebTCXGQDsIRIlaU7rFl5hR0jch9cT0vlST9AmjQtgw4StCRUODfsu7n2lJUFPjaMfGn
	GPLAJuJ1InqG9To+WQUc/M4iBV/WzLfr5arYaLvqj2W2cHXCHEd9wZ3nfEEUm2IFeWhLwF5d/TM
	qw0NJqgBLRp59xfcM5zv2MQtVd3pTfRJOkfBO4HMvth/yoRWlpWgHQxkUqjfHTt0w9/nACHrJyj
	gWTHF78Y25B0F6zLgd7oqUOMJiwgv/Zq2qHy8K2r3v6XEOXuYdmF+AC0T32LRe6YE+U2rNshGuY
	eEqbI5xmTwRx2/GZVs/w2mkQLCJ/mdROtNpTyKgtOt61dknfyippPQz6TO2CZ+JaqdvdpzcYnIc
	Xeu7/wLagOE9X6Vtiy86URnFF+8n8j1CDvQ+QXgcqk58cnSe+RpWudKaHRmNaDd+UvykAMN0yCt
	6op5YrMmBPEQQ8VVfpMvwgPkl257dLkiMA4ZsnhZNEk61M3iuAYcFwMOX1BuDY8M7h9AqIVe3n3
	HGHUC1wuOHZkT2AeZ0+QH4BkfYmaHk8qExCXRDNsU
X-Received: by 2002:a05:600c:c107:b0:4bb:6687:5394 with SMTP id 5b1f17b1804b1-4bdcf8ba145mr400043375e9.9.1798825651278;
        Fri, 01 Jan 2027 09:47:31 -0800 (PST)
Received: from DESKTOP-OSK5VOE ([2a01:e0a:d10:7e20:e1a8:a691:7fba:7056])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm945066925e9.1.2027.01.01.09.47.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 09:47:30 -0800 (PST)
From: =?UTF-8?q?St=C3=A9phane=20ANCELOT?= <sancelot88@gmail.com>
To: linux-media@vger.kernel.org
Cc: neil.armstrong@linaro.org,
	mchehab@kernel.org,
	gregkh@linuxfoundation.org,
	khilman@baylibre.com,
	jbrunet@baylibre.com,
	martin.blumenstingl@googlemail.com,
	nicolas.dufresne@collabora.com,
	doruk@0sec.ai,
	linux.amoon@gmail.com,
	christianshewitt@gmail.com,
	linux-amlogic@lists.infradead.org,
	linux-staging@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	sancelot88@gmail.com
Subject: [PATCH 01/10] media: meson: vdec: do not clear the isolation of the HEVC core
Date: Fri,  1 Jan 2027 18:46:50 +0100
Message-ID: <20270101174659.883-2-sancelot88@gmail.com>
X-Mailer: git-send-email 2.53.0.windows.1
In-Reply-To: <20270101174659.883-1-sancelot88@gmail.com>
References: <20270101174659.883-1-sancelot88@gmail.com>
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

VDEC_1 writes the whole AO_RTI_GEN_PWR_ISO0 register when it starts and
stops, except on SM1. This removes the isolation of the HEVC core (0xc00)
while that core has no power.

On an X96 Mini (Amlogic S905W), starting a VP9 video after a H.264 one then
freezes the whole board: no oops, no network and no automatic reboot.

Only touch the two bits of VDEC_1.

The analysis, the patch and this text were written with an AI assistant
(Claude Code).

Fixes: 3e7f51bd9607 ("media: meson: add v4l2 m2m video decoder driver")
Signed-off-by: Stéphane ANCELOT <sancelot88@gmail.com>
---
 drivers/staging/media/meson/vdec/vdec_1.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/staging/media/meson/vdec/vdec_1.c b/drivers/staging/media/meson/vdec/vdec_1.c
index a65cb4959..2a61ae80a 100644
--- a/drivers/staging/media/meson/vdec/vdec_1.c
+++ b/drivers/staging/media/meson/vdec/vdec_1.c
@@ -19,6 +19,7 @@
 #define AO_RTI_GEN_PWR_ISO0	0xec
 	#define GEN_PWR_VDEC_1 (BIT(3) | BIT(2))
 	#define GEN_PWR_VDEC_1_SM1 (BIT(1))
+	#define GEN_ISO_VDEC_1 (BIT(7) | BIT(6))
 
 #define MC_SIZE			(4096 * 4)
 
@@ -147,7 +148,8 @@ static void __vdec_1_stop(struct amvdec_session *sess)
 		regmap_update_bits(core->regmap_ao, AO_RTI_GEN_PWR_ISO0,
 				   GEN_PWR_VDEC_1_SM1, GEN_PWR_VDEC_1_SM1);
 	else
-		regmap_write(core->regmap_ao, AO_RTI_GEN_PWR_ISO0, 0xc0);
+		regmap_update_bits(core->regmap_ao, AO_RTI_GEN_PWR_ISO0,
+				   GEN_ISO_VDEC_1, GEN_ISO_VDEC_1);
 	/* power off vdec1 memories */
 	amvdec_write_dos(core, DOS_MEM_PD_VDEC, 0xffffffff);
 	/* power off vdec1 */
@@ -207,7 +209,8 @@ static int vdec_1_start(struct amvdec_session *sess)
 		regmap_update_bits(core->regmap_ao, AO_RTI_GEN_PWR_ISO0,
 				   GEN_PWR_VDEC_1_SM1, 0);
 	else
-		regmap_write(core->regmap_ao, AO_RTI_GEN_PWR_ISO0, 0);
+		regmap_update_bits(core->regmap_ao, AO_RTI_GEN_PWR_ISO0,
+				   GEN_ISO_VDEC_1, 0);
 	/* Reset DOS top registers */
 	amvdec_write_dos(core, DOS_VDEC_MCRCC_STALL_CTRL, 0);
 
-- 
2.43.0

