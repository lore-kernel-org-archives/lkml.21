Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391761;
	b=5dZV8H2HluA2wouZclq/SaBgd60/IjcxrVgwUeC1NmPWSdQYBoqWcocOvmo2PsezsEhF
	 MmthtfVmFsEIe8Gegp+Lr+ZOsKVP3VTknDDnSchu5+siykNgZ6FHiCU1nLoV3Py7Q0ENR
	 LYFvoCz8wL2EtUyoZ7CMvB0rQserGxK5NLJz7AACgnozyFxNDYuaQ+Zppnn5Ig4NAlt6A
	 S4iN8YJKtaUPMIAfKqXwPMMstHdl2yfYG6p6is0Ar3K7N0QwGcJxJuK7H2y90kt/LBEID
	 kqQnxrUwdEyK2gBQBy0O4oTQSXYWs/9ukJheFoKCdLLFRO8kcbG1QRVTMp2FvkjlnYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391761;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=RH1FaArvbpG8pMPizkzY4hGYwnLLXa6KcNxxRdh1DdY=;
	b=GKAhGBB6kmSy5mM8ESMqSG4whsbf5dfz+sXPHpHMK9HsX3PC6qLSDr06ocjoMT1irAo7
	 w7rq86CKrDuyX9cnJeZ21hzH22UiLXRz8ZRYBvBLNsvzvE3ibZ33lRu1mNslCpa351eFV
	 O3Nbl+zp1+iZPX5mCDtcZJwlGHxJ5LwGJRr3QcNa/bC78UYdTsn0xf0Dh0u22u9RXfUzi
	 /HImeCSOn4A6JrANETOtmt3PI8JYl/hD/ctqU88FeU7cQBBvuUveasevbJizABDzE7wTI
	 Dog3yI5Ne3n1oJH4He5sSwmcT5OuDlPZA6U9Dr/qDUybGHe06oo/5ie1JqOQlf6OFZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cKMbIuD4;
	arc=none smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B13D560A2627
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 03:29:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B13D560A2627
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cKMbIuD4
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-865d82bfaecso937402a34.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 19:29:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797391760; x=1797996560; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RH1FaArvbpG8pMPizkzY4hGYwnLLXa6KcNxxRdh1DdY=;
        b=cKMbIuD4wlz4oHmhiEwBuwmZ9le3wFC48kgq5E5kRrg1kkyKSWt2PlrByD69XkHuOV
         f42pP9+cZme8VJP3rqbWB5yv/a3aiKiiDCueGx9IY/SQ5wIka+DSeHJZtuxO/1H0k3hJ
         RzYgNPw9vklgPQwpxm8Z3PTpQxYR87P2N14QMrzOZuQ/il86w2IK2gVKimTWpdLwWhlp
         /nnYcMROJYqRWyvQTC1bnWr5liBzcvNOwf1FxbMGxHMQlklKJCP/hLyGkIf8sST+FOEy
         Ji27m3rOCZVQSRI3ipo/rEYAP1vk8Kv0So2WNJ/l5YZ8Fey0qQQSxh9/9aTNgg0s9uPS
         NAHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797391760; x=1797996560;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RH1FaArvbpG8pMPizkzY4hGYwnLLXa6KcNxxRdh1DdY=;
        b=y05rVsU2fzVrgpJKLox20vM+BOxIHFaGLAxylDqnTOXaL9d80oF29qfVC/aKxUyuT8
         nFNakwdWJW2SY1kimAB2V1ew0hGzCqR9uvO5siV/6kqcyD5hFJz749zntoq19BnLLshD
         79OlK+VmiNAUC4oFSQetmdZOhGGGIDl7cIGsonts0tYuIfXkVhhlrGeZHyzu3fpW+Wxd
         dli4Ul33EzqukQZrPfebOK1VXhyRceuN5MLBoIUjPTu8IuCD8xihI9ori9TEvt1oaipl
         MNHUzdrQ05b/1MlKJvRRHa2pVw8o6m1bKttMAeZxE9f6WUbHdKSOogqzuagGuCkkXipz
         Y8xA==
X-Forwarded-Encrypted: i=1; AL+hErGD9BsmH40H2HxJA4N4GoYk6/66gZ27GbAu0MLTL5ASFCXL7a5vqDBeebdHi/bDJ7mJ0Q1DRCt477E3iuQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGfFroO6A/xcFmaGQDjFChBr0vOrIaeg/JwjVbuzLi4oyMLsIMT
	UDs9YsoQqHyM05QBiVnGKQlxv/n1weU628W6zPBZ7isJQh5HFRtfSCED
X-Gm-Gg: AZFdTZcFnqVoZIxoClVuVX8QJJXMaBAKNVLqE0UTNMXIXayZbNPiHUtVo56oQdNpiQF
	77G9Ge8i1U78h2AyqGo3IGpX73FmTHD/CmdMyFxLEY5mc1LbO+mZfi5RdYUWg8Mf/midjNIT8dr
	r08Zcrj7Czp195SgOnL4q2I6VlDV5FzOwl+ZDIA7m7P1XRELZUdDtlLCfN6b3HQdA8glwSp+SIV
	HSpMMuQ8kvUAKhYDhX+G/8FOV4nmpI2C8WX7JXM510l9QJr5HHvpqnBQd43EcGBiWqFCji7KyU+
	UrhuiY8NeTwbv8CIPER2CwiHpM/4/o8bgG31SUe7j6wamNiO1sZtB3VL2+oKCHzwOrkJSSD/1eL
	W94xC3dq/MCRp8DxYyQ4qCfnNLcwPwa796vHnmOPr5xSXc8wIlA9z5cNJNQv1pUqhTRr/2CykNA
	53VdaiVjyatukLRtW3p17bTF0Pqv31TBn9FG6Uwe/y/2XjjKzvRohPlqH56yLYDZCWD42/IFOyz
	YuHFliX6x8tECmhsOsm3kyZ+KVVenNTa4VWgLUja8ZbLj2kw7OZTs+IxC7iVhl/knDbEYs6MIcN
	wKerSgw+lsmc2aI2GGH5fmwaR+Cg/KLPD4rusX2zYHcN6a5O/xn11tBkMSrQznI6W3XlvZ62OTp
	tbWFGieMCqEoZDtG3u8ZnHZFQ+nCrGESxbxPu6zQncXfP206H1XF1/FAuH72FggY9uDh0alOx2Y
	JoQyt6VKEHxFQMzD2tH8eP00GF32b1FZ0ONswKGdkCi550Mp+Ea8Mb2DnN/MHjDrWJw3i2/6MoT
	h4=
X-Received: by 2002:a05:6830:264b:b0:85d:4ed7:1caa with SMTP id 46e09a7af769-8661cf7dc34mr692145a34.29.1797391759656;
        Tue, 15 Dec 2026 19:29:19 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961e02a5sm4039854a34.23.2026.12.15.19.29.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:29:19 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 20:29:08 -0700
Subject: [PATCH v14 11/13] dt-bindings: serial: snps-dw-apb-uart: add
 Allwinner A523
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-submit-h616-uart-fifo-v1-v14-11-5236b215cfdb@gmail.com>
References: <20261215-submit-h616-uart-fifo-v1-v14-0-5236b215cfdb@gmail.com>
In-Reply-To: <20261215-submit-h616-uart-fifo-v1-v14-0-5236b215cfdb@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 Benjamin Larsson <benjamin.larsson@genexis.eu>, 
 Christian Marangi <ansuelsmth@gmail.com>
Cc: Crescent Hsieh <crescentcy.hsieh@moxa.com>, 
 linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, James Hilliard <james.hilliard1@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.17-dev

The A523 UART integration has different FIFO depths across its controllers
and reports each controller's depth in the FIFO Clock Control register.
The receive thresholds follow the standard DesignWare FIFO-relative
mapping, while the optional-register layout differs from the generic
DesignWare integration.

Add a compatible for this integration, also used by A527 and T527, with
snps,dw-apb-uart as a fallback.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
index 35555f3bd309..7ba89b02fcf5 100644
--- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
+++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
@@ -60,6 +60,7 @@ properties:
       - items:
           - enum:
               - allwinner,sun50i-h616-uart
+              - allwinner,sun55i-a523-uart
               - ambarella,cv75-uart
               - anlogic,dr1v90-uart
               - brcm,bcm11351-dw-apb-uart

-- 
2.53.0

