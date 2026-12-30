Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798669867;
	b=xpwlnFEKzZ7Lk8YmF7bVhz/P+aaYT00FzG7eBINqQc96VH8gFmW5ouUR+4zWU8vN6OyS
	 QkzX8HaYVj94Ut8bzk4Rvq4GDPq8ZlW4XnjMaMJw10VrKYmDrWbEtbIJ6zvBgS3NlpgDE
	 OX1GSCO4h+p+oqpeA0HiYY/Spz/V9XH4VyXxFtiO8pH56CiM5sbWKCnGVSWXVa/S7PPjx
	 KEa86xDls4BlIm2+xIADEDCWiKRwuzCKNtPGKiNesILQaAhuX+so/DJPr1bcBwquNIltu
	 N9fs84CwKOaVA3V5QJMCIUHyxZTetAOJ87vfAGGxl91BEGd3rIIoE3ypAjMgqrb91OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798669867;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=l7dmZHBskGynfz8QYmzspfzM1gTq6iU8JXhML5WLb24=;
	b=EUWSA/H7cIgo9YjqGT+OP1iWBvuUs6jA9YMdieoGaBHZPZ0TOn6TCZ04PLzemQjr/E0m
	 sXCfiZ/o0NdtpMfPlZU6AugYCs8h6rsEPB/puDQC0XRfMypj7mUGoix2vpXk/dr42N5/C
	 /JtXls0RM55zncv63vTi2PpUX6vJC9ZjQIV6azwzfYkINJGSo5Q3l0hqhWyqzsru7Taon
	 bAJaMxe/+7XnQo8tzVEHmPVvjqFpLq1G/ezTy/aBn1hFIi/T1dpxXC7DXoidV4AYSg5rC
	 3ojvNJKHEaW8fYKLOwqVNl6Khf9re/kJml98hXEFn5QgJxRUXSXM46xl2b5Lxlo4KfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=CPAvx+AE;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BECD8606A688
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 22:31:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BECD8606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=CPAvx+AE
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4efee1d20d1so3651787f8f.2
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 14:31:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798669865; x=1799274665; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l7dmZHBskGynfz8QYmzspfzM1gTq6iU8JXhML5WLb24=;
        b=CPAvx+AE51ZxsU06OCBulEp/+rV6cLsk2aQLdYMmyi0R8dQddTihWp9534+PTme3be
         Vas/v7zA4hpnTZTpB66UVENTzF4AaRKlR45d33VuhjEy0XD8xrSTJ7jVjFg23oXr+WTH
         n9az4qHNyHVsHhzRuGMeyxe+OGjlakIOyiTPIt/kdTI/G4UtQrtMOB9iEj8LHXzyn7r9
         Pnn9lwbB6Kh18vsvSIbcM4ZhCDnVfQMIzgJTPlRR7ThjVPAkJV86a4aju8jWFh9C0AsM
         x5crMQtWvrSpSdWlU/jr9FeNsRsKEytRTXrHcuLodXBwzG/xhgG/WIctyvuRxud07qaJ
         QsSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798669865; x=1799274665;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l7dmZHBskGynfz8QYmzspfzM1gTq6iU8JXhML5WLb24=;
        b=PlQeVg10F4se+0kSevQP6UO4TYO36bro1fVyxe4avV/m2l+8YKdbEO7vd3JcK2Nxgv
         A87xrRL/Gc6kJx3Fj3sT//bJuNpJPeH+TIGbBn8zQRFNDLzZsg2e8qJBjW+o7zIyU9ST
         +YA0XVOCuxV30BerakWPQPY58gP7AdFhi7iZfqKQkJqtEOtNSl9D5t2fSC9uCOZI0e7l
         X/eHbI00w6HJFh6HfBLWWoIzygAtcfkjMZM5EABvaHcL66mNe3jMdxtGumyKOEVu8+kb
         ZV5m8D5Wg6qHMuVh8OJ+Ng8IoONHYiz08pmfWYKQ6TBZhDUunp8fM8zjSDkuQqSamxo7
         X2oQ==
X-Forwarded-Encrypted: i=1; AL+hErGcS2cUm2KB21p3SBeif1A6UliVfzW4UURGzbaiq4wLmzADIL0/VrBTDQ2sCPuWoOQftLpFwnwBCgSUzRc=@vger.kernel.org
X-Gm-Message-State: AB4q+uF0lDMAFUk/hwgbTpFWhkqPs/MP7QfVKOXmi9WJVVzl15giZ9JA
	EqPoJOzI8yaRRpb3VsG5phIW57O1E7CyyaadcHNMuFbo6Jhkyw/6X2Xs2SKadLrv7MA=
X-Gm-Gg: AZFdTZfJnongZoGcq3D2jZPjxMoDQawmQ43fjm/BSxH8sAutXu1fc862pVAcWtGrR5K
	qU15doDHCfxyZjnZYn548d1JFmKwZRRLXiE5exsT9WFmWYFQO50QastxlaCDIrm8HM0O61u+u9O
	ouXq/cayUdLHH+xJZUN76mVLRYRL1l0wKcpnFCuPz4xdnmVPbSBseylr+vhN2vw0Nskl623UDcS
	qqNyh3oyp4pGHY45ku81zTbzaI/fVXE5SYqstDxBi+5kAdEez6/DH1awLPFPKZxgHX5mXz0To+/
	dytNTpJflhSXrURjICkoO8iJPb9ENWROttOjgJIaXEkYWvbtnmLRNzejIvpafoUAbedQF6TF5b8
	kgH8JpXk1eG/LIKB0HyP/1EiCiFvpH22ch+ePNEBTz3RiaSB/c/qqd2Ft5OE/5/He1IH9JW4sUr
	QGR84+ClVkXG1hlPj8u6B9siXISEVWMNKwOyIS0SnqQ9GaI5wf2e4KtQtywRQrNMMH+3O7HqBgg
	dpimYcwPdulHR/8130oJLosz3UVNVb/hpLiAiHKAJsUTpsxtODJoTKJ+UFmR1PRb71CC5h0m0hs
	OwrVfyeTqDTcI4FFZxV6h1tN8PcocYqEP2CcDlad6pCLdBVvwDXWPOLLkXlyTibinOLacWxFyCe
	2FcpOosU5ySjXomB5
X-Received: by 2002:a05:6000:2301:b0:4f1:502c:cf73 with SMTP id ffacd0b85a97d-4f1502cd1a1mr29658584f8f.0.1798669865143;
        Wed, 30 Dec 2026 14:31:05 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f17bf8cbf0sm7711293f8f.57.2026.12.30.14.31.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 14:31:04 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Wed, 30 Dec 2026 23:30:42 +0100
Subject: [PATCH v2 07/15] clk: do not follow a reparented clock in
 clk_change_rate()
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
Message-Id: <20261230-clk-ccf-range-fixups-v2-7-bfa55375deb0@baylibre.com>
References: <20261230-clk-ccf-range-fixups-v2-0-bfa55375deb0@baylibre.com>
In-Reply-To: <20261230-clk-ccf-range-fixups-v2-0-bfa55375deb0@baylibre.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 James Hogan <jhogan@kernel.org>, 
 Michael Turquette <mturquette@baylibre.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, Ulf Hansson <ulfh@kernel.org>, 
 Sergio Paracuellos <sergio.paracuellos@gmail.com>, 
 Heiko Stuebner <heiko@sntech.de>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Kishon Vijay Abraham I <kishon@kernel.org>, 
 Linus Walleij <linusw@kernel.org>, Tomeu Vizoso <tomeu@tomeuvizoso.net>, 
 Tero Kristo <t-kristo@ti.com>, Russell King <linux@armlinux.org.uk>, 
 Chanwoo Choi <cw00.choi@samsung.com>, Jian Hu <jian.hu@amlogic.com>, 
 Yu Tu <yu.tu@amlogic.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 linux-doc@vger.kernel.org, Jerome Brunet <jbrunet@baylibre.com>, 
 Sashiko <sashiko-bot@kernel.org>, stable+noautosel@kernel.org
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2235; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=JgZG3MPIzyje/8O7AN3Nl6OAwIv8FibaowT2WTLG9F8=;
 b=kA0DAAoWrRk/eyua5RcByyZiAGs1hhmiSPBeNvTPry/qzXOnl+fIEBCHpCCOw2TqDYGXaJKnp
 oh1BAAWCgAdFiEEfAt7F+4ZKvSalyzbrRk/eyua5RcFAms1hhkACgkQrRk/eyua5RcyEAD/UB7U
 DbsAMvad8s8eLeauSd7z/vQxcRnRf7GId8OP3aEA/1HCx+/aLNDlBytwc40pF2GxLXvK/Ev21sh
 3D9n4juoO
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

Some providers change the topology or use the consumer API in .set_rate().
This is wrong, because the framework is walking the tree at that time.
clk_change_rate() uses a safe list walk to cope with them, as the clock it
handles may move.

The safe walk picks the next child before it handles the current one. This
breaks valid rate changes: if the next child is a mux that moves to its new
parent in the meantime, the walk follows it there and skips the remaining
children, which keep a stale rate. Pick the next child again after the
current one is handled.

This still fails if a provider makes both the current and the next child
move. The offending drivers need to be fixed. A plain list walk is enough
after that.

Fixes: 067bb1741c27 ("clk: prevent erronous parsing of children during rate change")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-278502@kernel.org
Cc: <stable+noautosel@kernel.org> # not seen in real life
Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
 drivers/clk/clk.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index dd86e078c12e..5f1c2a8ca3dd 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -2549,14 +2549,21 @@ static void clk_change_rate(struct clk_core *core)
 		(void)clk_calc_new_rates(core, core->new_rate);
 
 	/*
-	 * Use safe iteration, as change_rate can actually swap parents
-	 * for certain clock types.
+	 * Use safe iteration, as some providers change the topology or use the
+	 * consumer API in .set_rate(), and may move the current child. This is
+	 * wrong: the framework is walking the tree. Without them, a plain walk is
+	 * enough.
 	 */
 	hlist_for_each_entry_safe(child, tmp, &core->children, child_node) {
 		/* Skip children who will be reparented to another clock */
 		if (child->new_parent && child->new_parent != core)
 			continue;
+
 		clk_change_rate(child);
+
+		/* The change may have moved the next child: pick it again */
+		if (child->parent == core)
+			tmp = child->child_node.next;
 	}
 
 	/* handle the new child who might not be in core->children yet */

-- 
2.53.0

