Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797196150;
	b=MLxOhJKfFB78o24bj8qDOoyuU48AEgoLGqFzv2hHMvS67r70ZmLXJHewoPuluTmc9PXL
	 eCURcJLlQp4Bq4xORtVLvpq5zaR97V4tWLyJuMhdk0yIRoC7lFu6IZ3OH1TYnkwu3PJCI
	 QbuUSudXu4R07Ew95efjOqQqyDl9u8llBPwSDiP3tgbBKZlHdno85jZRBFbP5PbBZyuu2
	 ey2ApHys87SqiptyZHwXkhx8gUdtLMIeouG5LLRQM7GlXheh6Q5f7KUuHIyNuR39tYatN
	 CYgdCoRRzN7ROG6oDSDtZmNlQtSj6EGIgq6vYKZqP8EMlkDbP6+gcccJLVWS9Y/0vnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797196150;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=i4xeCIn06112KA/mjrBEHZj+Ae/sjwtUqjsgelyBvpE=;
	b=Cbp/tGY3U6X2Oi6ke3yGmRktkXszsj5aKlwP40BRgqOWg1VXEO7skS262ZwHIat73JSY
	 QiDQHQnBzM1qrd88qaLmcshxTufDR749OOZ2RPfSFPHSh8DXryjYNqeQufF6UAS3lcACr
	 XwMB9oJIPhpWHwn82bU5l9MjEHPli6zrGtevoegC7rbkYwm62tQ7h9dRaqWuJ3wGLEELV
	 9BGywgwJWTpmydFed/FydQf59KyZMAT9Xj+esVVVxZmMWD/xmewAiHvzJvWMA1sRF3ZbZ
	 k1aKUhmOl6XcxeS8oFWyNObcW3QEflBGr0bP4VPHpiMi7lCAE8Y36bNSN51gRnNWZMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="f/PBlUBg";
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BA1F606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 21:09:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BA1F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f/PBlUBg
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c55abbe80d3so458395866b.3
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 13:09:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797196148; x=1797800948; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=i4xeCIn06112KA/mjrBEHZj+Ae/sjwtUqjsgelyBvpE=;
        b=f/PBlUBgHtWMowBKhnsp5TxFRYputuua9jZ8/dLcMZ+u4u1+CGEZPFIANFGvIxMJgW
         rIfW/ZPzr4sgpocH1xWyjds0mshMH4wxZTBvHKuZkl/p940bkKwxiLe77KAc6gBL9Mz/
         9Qakf0KlGBL673SC32GjA/TFSLPuPiQl0nC15OA/jxf8+8fCGzPXJ50KN17ZqTRkH1qb
         9NYpTZELuwk0aNA79AB87YKtG3p1QzekXcUVeblvCfkm3yA4cRP+30+wNSa708yX+apU
         xnvCSSc1pxfQvob6WM0KvlrhyeKinYRdNAm14VsI36E0VOWfGmnRuS2iWbFyA07I4BNb
         GwbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797196148; x=1797800948;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i4xeCIn06112KA/mjrBEHZj+Ae/sjwtUqjsgelyBvpE=;
        b=MLzYjXTeYzZbYhsa0OhBHtXl2VnEnnqP5kn1xXo2yhW/PY5A5Iqa7m8wJqbewNMzd0
         oAAiqQf7MhFwHr1vfTS0rXdgkR09PBk2xA2Zc2wEFh1yE6dvFERXvITJu2mrqSFtFM+Y
         Xow2+icuFk2E+T4TQOGa43fM4qov+GwsmXHxrJ9nLV4yhBPkaH13kljIeM6kn4+z4YCn
         cMyn1L9rviW0Zg0Fzsg/9Li4C0PJsb8tYUNyJfonE322bcZzmfEeXmCTYSRj1aNIsrIx
         yK/ra0B8bRn3FPN8xChMkVKMHPdw4BZ1g983XZ4Bk00ORGG1HR3++87hIwtdzZaLaOsp
         pnzw==
X-Forwarded-Encrypted: i=1; AL+hErHpjmNI0ihVboMasGAxWM0YWf/yVGTsB2rNY6djMVOWtWshDau7xxOA4LC+j7lUQVKS0F/9mtjYuRybiew=@vger.kernel.org
X-Gm-Message-State: APuU4Z/uMD2pl0gtnvTaUR7+luiNA4O07xM8E/u1Aow13VgBRYiD0eZW
	ZFmpY/rAEkVBfRnMWLEluMIIOq5RbCZIZkKUEoKmFqOuhow8AAw0+ro=
X-Gm-Gg: AZFdTZc9wqQvbeCc4TzoJYARKgeBQ70wCo6UwsI/bNulTOngOzaJJrYBQF5mUnfAq0A
	Qz7SbEqkhLK9vLFAenCYBymXmnPPrRTe+l9wtaQRsDg5KcpvP8xdUbJMtjPW8lfo5Rxm2DjZRRk
	dy6vIsjGf6SAdHdR82FQkhK4ZhZGNnuLOgjgaotc0k1lFu2RDltN7O3AMH3mpjyI0DIzm5r01Te
	pak5X30h7rFQqGes3rH4LMy+wlJuKPxlg3Dq6SuImbpGsubvNf0eD71b7i4BMuKXl0wc/4RhzQF
	uKKaXR1wb9PLSsNkvwFpjiNRvNNG15SszBndilcxRSTmGp4QS9M/VRDCuROrv3Lrs7rz66JTVOe
	8X9j/jCTN/+Nw0ttoP4SuFGU40i+xverHTi18aX1hcRrczxuNPZd9f2oyk95z/3XFPintXoCZWb
	Ny3FkihBp0PJS8wqFGEF7+xw0AGUwxHb0ImrA//H2rgXXgHb5qbybmnMFA7vpwUOdvbMe+j+TMs
	YSNzeVEh7zKFc4xpvywMZAdWnXqkAiiAO4CbJxfsvYH/N7B+kKwUkZlz3D+tBshTryP/6D20SKb
	S219fpqtjhrEYWZWtUxk0dATHKi2VZ+2bpPkIVlrrl/BB1A7O+yxGSMiA7KxX1yzFQbM4mUWY4F
	abTqnBO+x8oyQtQpCkLgaAkdMRy3Sf7tVdGFfKp5/BISg4iDyxgYHVXFihAw+F8yRlQ/IEWjOMI
	fJ4s4=
X-Received: by 2002:a17:907:d8f:b0:c54:cfb7:892d with SMTP id a640c23a62f3a-c55eddc15eemr331815366b.32.1797196148341;
        Sun, 13 Dec 2026 13:09:08 -0800 (PST)
Received: from sohrab-omarchy.taila18b31.ts.net (2a02-a44e-4ae7-1-c0e-6d5a-8ae2-915.fixed6.kpn.net. [2a02:a44e:4ae7:1:c0e:6d5a:8ae2:915])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5601788ea1sm97762366b.25.2026.12.13.13.09.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 13:09:07 -0800 (PST)
From: Majid Hajiheidari <majidhhdri@gmail.com>
To: =?UTF-8?q?Timo=20K=C3=B6nnecke?= <mo@mowerk.net>
Cc: Bartosz Golaszewski <brgl@kernel.org>,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Shuai Zhang <shuai.zhang@oss.qualcomm.com>,
	linux-bluetooth@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] Bluetooth: hci_qca: WCN3950: Drop baudrate change vendor event
Date: Sun, 13 Dec 2026 22:09:05 +0100
Message-ID: <20261213210905.71686-1-majidhhdri@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212220803.571116-1-mo@mowerk.net>
References: <20261212220803.571116-1-mo@mowerk.net>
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

Hi Timo,

On Sat, 12 Dec 2026 23:08:03 +0100, Timo Könnecke wrote:
> On a WCN3950 (F(x)tec Pro1-X, SM6115) the firmware download after the
> baudrate change fails now and then:
>
>   Bluetooth: hci0: QCA TLV response size mismatch
>   Bluetooth: hci0: QCA Failed to request file: qca/cmbtfw12.tlv (-84)

Reproduced and tested on a Xiaomi Mi A3 (SM6125, WCN3950 product 0x0f /
ROM 0x0102 / SoC 0x40070120, 3.2 Mbaud, qca/cmbtfw12.tlv + cmnv12.bin)
on a 7.3.3-based kernel by power-cycling Bluetooth via btmgmt (2 s apart):

- Unpatched (33 setups): 20 first-try, 7 needed 1-3 retries, 5 failed all
  4 attempts with TLV size mismatch (one left HCI_Reset timing out with
  -110 until hci_uart reload).
- Patched (100 setups): 0 size mismatches, 94 first-try, 6 succeeded on
  1 retry, 0 failures.

The 6 retries each logged "Frame reassembly failed (-84)" 11-15 ms after
the version read (when the baudrate event normally arrives, ~11 ms median),
followed by the 100 ms baudrate-change timeout -- so the event arrived
corrupted and the retry recovered cleanly.

Tested-by: Majid Hajiheidari <majidhhdri@gmail.com> # sm6125-xiaomi-laurel-sprout

Thanks,
Majid
