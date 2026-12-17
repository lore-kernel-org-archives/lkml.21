Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535803;
	b=VUdjhqGuQr5j/nYKxBMvLjK3lsZzGnTlsmS1AbcDfWc7S26ckD6MTTzMnt32PYaF4c2R
	 Rpq/bKOcg+3HXIlWWsxCRfKFD7/0cuUNyefps2UN1yuDDIyooB6YUpHhDypj6bXHTN0zG
	 d1ZPOiBNYlGQP3Ox36U6VmjV6kwUrcTRedUnZIlklpJCHGXf+HOwzRtuTk1YXZC76QZ2u
	 GLp8577PRZ1Wwpk5/aJzOE1ZhjY2f7NkwbpR0JF3wb16D7dbWMuI498ewpYK2NnFDETpD
	 q0sIkYcXZIRzZVwb5lWiVRI125a+ISJcTKR/Z0U/hKniql+rww7hT0ovG6YtVneAHuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535803;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=kZfuq7u5LKm35IwPjHDE38OFnX4nNLokQEkgUdtbhWw=;
	b=GmClGahG+wCDzPo9zuTJtiFAahopepXE36JUDqbhM8wbc5VgbDFnrbIpl+MuQ/PSYheG
	 9ibKdz2M+2JeeZ1yrEujOpkvvR8JhV59Pg+u9F9bWsiGjdUSdrn8LdsMx3OI3mXOip7rD
	 352/ZfvLw2/0oQllyatEbrGJ3wpLwbaP2+T1YHvaALUf01/loER+1RZDt1uGJEVMpUfFy
	 DiH3Mn/fOvxcQFR0OGcYedpojMp6Xp77SDHXWp6Df64uIKcOr96smIfemrySLafNmLJN4
	 cw6rOSH2fNwzpLUUpQW2Y0IWUCpIBHP9zUonskkIGGBXUS5DThkJilrXO8OTTKVM4tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=olLeC89T;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 788C1606A6B4
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 19:30:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 788C1606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=olLeC89T
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c55ca0025c1so209088766b.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:30:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797535799; x=1798140599; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kZfuq7u5LKm35IwPjHDE38OFnX4nNLokQEkgUdtbhWw=;
        b=olLeC89Tn7d6rXGkqpmPZld43iqRa8wKNKB7HEsKNruFrpq5aFj71GgaaRkDFSlwf3
         Hvwbkfp98DgJU7e6bIFxl0nkOZgIF4GnFKLfnYiUjS6QVtmXdzOpMmBJsIWuTWtNzTXO
         zYNS+tA50bJpQjUYlVuNYuMCEl2CS08PFvPr2CRTNHELhgQX+G5d2gV002Ob9cfyacot
         ou1yMRQcmJguRlRHsuSvDLjFNGuvjgN9uo7DSgCyqXZltrQSzo0N/rvw88dgDHjnN8P0
         HNt+g4Y3SPiRFXDrMWz8FxtL1W/epmn3fgMVTPNk2YFCfVx7cCH9ooU1nhuYMuJurQLg
         oAMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797535799; x=1798140599;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kZfuq7u5LKm35IwPjHDE38OFnX4nNLokQEkgUdtbhWw=;
        b=FB377aquA0ABylI2S9mRkIuv3HDPIauLDdyi39y5bvKNWDo2d+pis2z9CdjOZciuHE
         I+KQW66/vtHWMQSrX2DlPztAsLCffZ+xOS/aZykHic91lhcODP+VowjkJb1K4110fJds
         wBMAhCGoVir3GHhuriUU3ZTZdS/cfbXjJ9xEW+l00ne81Mc1Rk8HO2VWlqTRYmPhjK0N
         3fbU28oFSFQkE7axxQLRxUMv+zwRxDrlfkEK05wh2VbfjhZXuuu9zvDdM16rEIZT0gqy
         QY4KFKLvHFUuZLlXQZH/zqv5G05CpBEf7zvsBZOyxJfuXgWakCcLg25+ZPkY/o8klGGi
         XSLA==
X-Forwarded-Encrypted: i=1; AL+hErEHXeblB7Q3pwSU/PST2HUdVFAX9xISKPbyh6dR+uwSjG+Hk0D5e1P8i4GBVOx7PyERRse2quKuAN378ng=@vger.kernel.org
X-Gm-Message-State: AB4q+uGgVabc+uHGxG4Hm5A7fuUNWdX7eEHxCEBM8DUdZwtnxzkkmiGb
	Pnmk7I3MoxSareK9tkjR+sU+A+aQkqb8cgoDedAGeuDMt4LMqG3d1Kjc
X-Gm-Gg: AZFdTZcN+oOCvAzSga0d00fV0aIL9rpFwvHnzL3OQ4b2eAHkdY5tBZVrZqeDRtfWCxz
	3PFd/viR1a1hWInP3zf454mR/0X9rI3hx85WBJOmkZQS3yRguSnbS2bb0DSHh7YrbkIhvVatTyw
	cgGwS720D0+d+yLbcKPa4pFRW9hvAf6N1TBuzIEpVjF8nQXnKRJBqKI5Z+aU1/2mOG3z9w4qYfY
	8oE81RAsB8zpe00HZQS13piNAC0qDm81dnjQuWRo8kzRUSMsGZBDiwnQU5+3BZLjwbt0ImRMJYs
	l2CyOJ7h0IAC/Xcn6J+Ac3y4WZna1IpZqk7fGWR+RJyvpWv0ctuem6QrnhFB+eFp1pvxB5t8Y02
	5wSUJNNA5zylTG/kdHB4zblQTf+W3VcmViKGeYOH2cKGi/DEaoCnFDMjakqLOmc8fdXyCQPlajP
	4vNWB+rgZtXJJzLu89TcsWE1ZKmoRP5+6TX6X7xM+Mb9QqsBDpfu6b1+tw8QVzWs+sGpzdV9xLj
	HeBLQWG8VdGin0K8jeUWIiNit63tbgJEk75LWfKFjN5KUv0d+XrlKz/cPvKnM4wFTx/AwAm5ilm
	yMQYOh67wOnNFrpO1tc661L6OWnNxn9NjFs7mw3amPIfM5dutzumO0jYkqtGeW0smB5Zbd3o+Xd
	gMlMPT64AHC0eWKELU8P8tMfkc7IW8tIzdpJmeaCWLz9L+yyfO4E9g4DP/bARUg==
X-Received: by 2002:a17:906:4fd3:b0:c50:8ff9:4f40 with SMTP id a640c23a62f3a-c56a3569ed2mr208982566b.11.1797535798614;
        Thu, 17 Dec 2026 11:29:58 -0800 (PST)
Received: from devuan.lan ([46.8.7.52])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805c1d950sm3276060a12.21.2026.12.17.11.29.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:29:58 -0800 (PST)
From: Herman Semenoff <germanaizek0@gmail.com>
X-Google-Original-From: Herman Semenoff <GermanAizek@yandex.ru>
To: Mathias Nyman <mathias.nyman@intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sergio Paracuellos <sergio.paracuellos@gmail.com>,
	"Chester A . Unal" <chester.a.unal@arinc9.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	linux-usb@vger.kernel.org,
	linux-mips@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Herman Semenoff <GermanAizek@yandex.ru>
Subject: [PATCH 1/2] usb: xhci: avoid unnecessary ERDP register read when clearing EHB
Date: Thu, 17 Dec 2026 22:30:25 +0300
Message-ID: <20261217193026.24565-2-GermanAizek@yandex.ru>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261217193026.24565-1-GermanAizek@yandex.ru>
References: <20261217193026.24565-1-GermanAizek@yandex.ru>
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

In xhci_update_erst_dequeue(), xhci_read_64(&ir->ir_set->erst_dequeue)
is currently performed unconditionally at function entry. However, when
clear_ehb is true, the early-return check ((temp_64 & ERST_PTR_MASK) ==
(deq & ERST_PTR_MASK) && !clear_ehb) can never trigger and temp_64 is
immediately overwritten before writing ERDP.

Skip reading ERDP when clear_ehb is true, avoiding two redundant
uncached MMIO reads on every xHCI interrupt handler exit.

Measured on a Xiaomi Mi Router 3G v1 (MediaTek MT7621, MIPS 1004Kc)
with a 64 GB USB 3.1 flash drive (SuperSpeed BOT) on top of
imod-interval-ns=0 (with 6.6.119 xhci-hcd/xhci-mtk-hcd):
  - Raw sequential read (256 MiB, bs=1M): 107.07 -> 111.87 MB/s
  - Direct file read (64 MiB, bs=64k):    92.21 -> 98.13 MB/s
  - Direct file read (16 MiB, bs=4k):     12.51 -> 13.39 MB/s
  - Direct file write (64 MiB, bs=64k):   17.52 -> 18.54 MB/s

Signed-off-by: Herman Semenoff <GermanAizek@yandex.ru>
---
 drivers/usb/host/xhci-ring.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/usb/host/xhci-ring.c b/drivers/usb/host/xhci-ring.c
index ec278a9f9540..3313104ef5ca 100644
--- a/drivers/usb/host/xhci-ring.c
+++ b/drivers/usb/host/xhci-ring.c
@@ -3048,7 +3048,6 @@ void xhci_update_erst_dequeue(struct xhci_hcd *xhci,
 	u64 temp_64;
 	dma_addr_t deq;
 
-	temp_64 = xhci_read_64(xhci, &ir->ir_set->erst_dequeue);
 	deq = xhci_trb_virt_to_dma(ir->event_ring->deq_seg,
 				   ir->event_ring->dequeue);
 	if (deq == 0)
@@ -3057,8 +3056,11 @@ void xhci_update_erst_dequeue(struct xhci_hcd *xhci,
 	 * Per 4.9.4, Software writes to the ERDP register shall always advance
 	 * the Event Ring Dequeue Pointer value.
 	 */
-	if ((temp_64 & ERST_PTR_MASK) == (deq & ERST_PTR_MASK) && !clear_ehb)
-		return;
+	if (!clear_ehb) {
+		temp_64 = xhci_read_64(xhci, &ir->ir_set->erst_dequeue);
+		if ((temp_64 & ERST_PTR_MASK) == (deq & ERST_PTR_MASK))
+			return;
+	}
 
 	/* Update HC event ring dequeue pointer */
 	temp_64 = ir->event_ring->deq_seg->num & ERST_DESI_MASK;
-- 
2.55.0

