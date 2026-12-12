Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797114329;
	b=0ao4qNcFOVBl3uldFb5cLwQvRrelHy3KaysPHIX6dnP5PoFeJSaxtBL8Nn78JNGgZFkj
	 GVjUoGhnMAGBe59Z3yThAalCWcWmYvDKGt5biDFSVA0f35FO3lcn4hCNJlCoIpdGayUjy
	 e1rtRJapQCaX1BqmSaAyaCgGbtTt0yypGVoOoIafDrsx1pxrbYctRK53vqbgS2zOlmw8K
	 2wFB6lwxh2/KsQSHSkKnFr/qGS2kxw9Mh24m/JXM8zyvWSVYudSQivTAvIA/OVADR15If
	 tURcAyEmxKFxNIVJYn0wYIdgYo26ijhIxXC1GRldNXCeFJXzVVV+XZ/KyIoYGwujnvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797114329;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zXWsWgYFQ6B0wJb3b60SZQNO606Nwm5J3szMiQvs6NA=;
	b=fj0lATXsx8v2lQTETIUWgHW+ZCRA60MNywWK2XP98wqci0LYr7c1obDTBreN7J9KwHM1
	 Gc1AZAwBzKZl1S6PpolxnoPCd9rHjZ3sUTYKBJ+w7KSak2spBHzrk+++XSa3ExpSVhxeu
	 JUgxw5aNzYmD9rlbPHboCtDlaCmxSpF1xysRnUcIS8oxblFi+sKbDA9P125UlBoCqaQ0e
	 kxGPDNpMR1B1h9BeV6JQQhzIrf9GKt+MfCySIeE6lCr5worUgJI2LpY1jQub97SXnTLuf
	 IUF/zSN5V8oKs4x4ev+I8BIlhG38v+UVM3b+OSaXSKxx0GTA40x6ZXbYkBkKqknbemA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lflXN1CT;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B9A7606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 22:25:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B9A7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lflXN1CT
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f03eeda984so11724155ad.2
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 14:25:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797114329; x=1797719129; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zXWsWgYFQ6B0wJb3b60SZQNO606Nwm5J3szMiQvs6NA=;
        b=lflXN1CTQUYQC46h5qUSllWPIarxvQydH3HSP0R3zUyNFV1h3Oynr7mX9VGCNIj8JU
         6nt01IhcblsV7rWZflhvz+8KlN3JTTBYz13JO2Qtz9pL/Ll+SJqdr+pTNYJ0ke+7Z4au
         YWBQyYGd8AXk9HiX+Slbr1bAw8AWtCFBTF7vBeDDfUoEfd05Cd1EuRUxwdPue2A4Q4uR
         u9scgixI6cK1iZnop1L8eYFia/9eeTUqDb0W8BwAagCzGinK5Pm+HSfyadRhnqNKSNBP
         DCwbQDnQOSXpgGSOSBRsjZl1QWwnMUSsCH5VC9ZRK8DCbAPcAnhUEp4XMiO65dLdTAx+
         a56g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797114329; x=1797719129;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zXWsWgYFQ6B0wJb3b60SZQNO606Nwm5J3szMiQvs6NA=;
        b=UrXwgvE15e9GR4Z/Y1IMvxlfJb9z0mGNiC3z/+AzCDv+/ypZnM4h2J3y+vhl7yiXv7
         P60UwG2yyUX+xsFNrOBp9p5Hi1z9YsG3GGlplXUfOMIJ184JPEqYl/nIQS+y712dEC3I
         iO1iLZ/Qje08TsfJ3iZNOLsXI7GnwydrbP4h6VxGrHt9LGHQsI6psORj1wuu5EXPs/+T
         x0cQC3n3vL+1YW/qYEnIpLZVX824TESKFEshYU5NlSBxrMx+/xpovUWuViJwzbbyy5Bz
         p/KD9boBd1o0viAz43QpVBgLE8pQwPrQMxcjovGQvpuatyoAcojd0uD14T9fpQd8krzO
         lX3w==
X-Forwarded-Encrypted: i=1; AL+hErEyxqpQ/UOwN36GVCosvMlmFsXgbOrEhSHkzYsXrM5EaxQpRGHlmUOVnEsAlWdPwXfVFOi8bAJDUVSsECk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEgn3rgS7S5Br4F/DXnBlFDRyfvcx9obgEIJ4/U1g3OfHkm9p57
	t8E5nkbDuiBhVgL82RQPSEbFxDtsm8LLpiMUhvBTRkD5pNB4HEjy4gM=
X-Gm-Gg: AZFdTZeK0zH+W/IWS86boRdapWOf9VHt0INMZtbKbf6LcMlHIC3Z7EzzFIdJ4l86pbN
	xA2BubRLUvKbSEhp4A4BYHp7bQGlLkkpoNTFq03/m+BCUue4+0wVErnEgRYLwO04M4Gb/UstA6I
	aaZc59RSmSQRwkxBPgPl95/qnsqOZVm5G5IwuDbAkB0z5lf4dhpiO2qr1283Xy9OYtR2ttVlHJV
	UFoivsVvbbPpdZ7GS6XHfh/KWsSsy2jBmWb7vJT930I/OWReiHyVWBat19IbmDftM3GT6c31QrZ
	LJy8LGzYM/877MBYJCOx4x8TG9JQm2pDeARhvZjxosadUpgS6Z2Qgm38Cfy8JPWv7pOmINPDk2E
	hHkY06IwHpD673hFCdhwqi/ZWlW0Wavz0KEzALB+3OE2yvRkqTSYK2Xug7pG5XwB1ClQ/wgKajR
	4hz28SSt55MNMBiPDgt8CJ7eulJnhK2rmfzJT0Gwkc7huUNv6bi+GaJvHXXxkZGhhiot13c4SgW
	Axdx/W1GMT4LhxTMBG35441N78DOqdr7PaH3zb1f9XqpsWxYqjGWP4GFsOqadgrlmtvqIIIBfG/
	Zom6h7srcEu9jjFNnEmmrt5IqrBhjopTxfexz/Xy4qUIHdakF4jjVfY4PTcu8nvoXB0kA4T8PIL
	NIHGwjFe3rWDsug==
X-Received: by 2002:a17:90b:570d:b0:3b4:1926:9e96 with SMTP id 98e67ed59e1d1-3b8e9fd891emr1181360a91.35.1797114328923;
        Sat, 12 Dec 2026 14:25:28 -0800 (PST)
Received: from freddie-kane.lan ([71.212.222.246])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4d577csm9684802a91.9.2026.12.12.14.25.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 14:25:27 -0800 (PST)
From: Burke Cates <burke.cates@gmail.com>
To: 26rote@gmail.com
Cc: vkoul@kernel.org,
	neil.armstrong@linaro.org,
	mani@kernel.org,
	konrad.dybcio@oss.qualcomm.com,
	dmitry.baryshkov@oss.qualcomm.com,
	val@packett.cool,
	wesley.cheng@oss.qualcomm.com,
	abel.vesa@oss.qualcomm.com,
	linux-arm-msm@vger.kernel.org,
	linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] phy: qcom: qmp-combo: Leave the USB PCS alone in DP-only mode
Date: Sat, 12 Dec 2026 14:25:22 -0800
Message-ID: <20261212222522.1140055-1-burke.cates@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261103135051.1668-1-26rote@gmail.com>
References: <20261103135051.1668-1-26rote@gmail.com>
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

On Tue, Nov 03, 2026 at 10:50:51PM +0900, Joonhoe Kim wrote:
> On a Lenovo Y700 Gen 5 (TB323FU, Kaanapali) with a USB-C monitor
> in pin assignment C, resume from s2idle fails with "phy initialization
> timed-out", the dwc3 resume returns -110 and USB stops working.

I see the same failure on an ASUS Zenbook A16 (UX3607OA, Glymur), and
this patch fixes it. Here the monitor was already unplugged before the
suspend: the mux switch is skipped while the DP PHY is still powered on
("DP PHY is still in use, delaying switch") and nothing retries it, so
the empty port goes into s2idle in DP-only mode.

Test: plug in a 4-lane DP-only monitor, unplug it, s2idle with the port
empty, resume, plug in a USB 3 card reader.

  without the patch: USB on that port dead after resume, 2 of 2
  with the patch:    reader at 5 Gb/s after resume, 3 of 3 (one boot)

With the patch there was no PHY timeout in any of these cycles, neither
on resume nor when the reader was plugged into the port still in DP-only
mode.

This was on v7.4-rc5 with out-of-tree Glymur patches, including others
to this driver and Krishna Kurapati's "usb: dwc3: qcom: Add support to
skip phy management by USB core", with USB wakeup disabled on the
controllers. So dwc3 really exits and re-inits the PHY over s2idle here.

One of the four monitor plugs with the patch left the monitor dark after
link training had succeeded. Replugging it helped. I don't know the
cause and have nothing that points to this patch.

Suspend with the monitor still connected was not tested.

Tested-by: Burke Cates <burke.cates@gmail.com> # ASUS Zenbook A16 (UX3607OA)

AI coding assistants helped run these tests and draft this reply; the
results are from the hardware runs.

Thanks,
Burke
