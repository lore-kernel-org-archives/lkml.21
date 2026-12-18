Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.115
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797633835;
	b=hTBznm7XtCBh9Wf+NZGWFyQkHrIcyKW0urRBHxP5ER85e/GCceEPUKiDnaZSIImNTPeY
	 PtIY+MFHpkc+WoZQm+DlpqjpYMQvu2m1MNb92DeB1AUw3hfNhSKK3IMB108zXQfuKJssV
	 wvye1/MQUCNHpe5wUqBQxqYG3lViS9aQFNqC3TlhzfRX0U1gjTSEHQ63kCie9lTeZLgyj
	 4c0D3R9NCRDVUlXmvMIJaNJMbQC0sBw29ZDy55NummfJT1Qv+iATUiQl2/kDumkdg97cm
	 FbnA6hZNVFQogdldzWIE1X8UU1+7eEDq7YWGpGJITPtLMfjk2RTuDUclkUuaH/pEJKQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797633835;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=+Ze2++vyv3oBPZdXGfWiV/u+B42WjG38ObqBkLIyIS4=;
	b=VJLtWEOu7KH9KaqZXanEkCRQc2sUKv7XVZq0rb+aVB5ekgKpqNcbOojBswhpiFRYy5Io
	 RQHetf0N/UxpmQy9vc+iaS00IlbL6ebR8xnlzcTstAHoZ/QyWRTlh5bRocQIpcVHAXcry
	 +Fyzl0BaSNMssRBSOVIO1jwA/lU3nrL6RQCLC74Asfv1/IBaB10j9SGrsBeMChuT9Uy32
	 zi5yBYHosBN6Gfc78fWkJLHm8d02u2aEhppzEhC8IdCEOTRqW8AsvKrVR7SbELhor0rEV
	 6XhIntaL/qhzUAGWlgEl41ijXQe6Yhtq10CB+sRCCmtYosOlP24h2hMZrV2B69EXNMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=iav.lv;
	spf=pass smtp.mailfrom=iav.lv;
	dkim=pass header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b=e7hDEMYe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.115
Received: from sender-pp-f115.zoho.eu (sender-pp-f115.zoho.eu [136.143.169.115])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BFFF606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 22:43:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BFFF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iav.lv
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iav.lv
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b=e7hDEMYe
ARC-Seal: i=1; a=rsa-sha256; t=1797633816; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=fNEZ+zwg7pw07VdSi/U9CPuvYV/axhJl9ddZ//TA8LKrUXfdVBOTO1RrFhybQKNuJThDD2K8CsRcg+MYKIBPaTi8LDop5VF7MurL7VyrcJ6DXrmMHeVKwC9AKYxEFmjhJeyHHpELIEX8PWCTY2HzpwhZXarTyBlfV6rX9A9VQec=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1797633816; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=+Ze2++vyv3oBPZdXGfWiV/u+B42WjG38ObqBkLIyIS4=; 
	b=NauvWbByFiqEarimPplK8QujOOEoSkaTzG5I2fKRCt9NEqyo6MEXEwIB4UhEbSgWVYj3S6Qqy7eqiNsi3XFlkJCg7OH8uiULQervlcylwc3Ws4tcGwXWfy98irxJwZrccwW4p+svzgTDrVLJeQIgB8LXQI7F/gN3TzRUMzlprKk=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=iav.lv;
	spf=pass  smtp.mailfrom=iav@iav.lv;
	dmarc=pass header.from=<iav@iav.lv>
DKIM-Signature: a=rsa-sha256; b=e7hDEMYeG30jjP4INYXazEUEwvgtm+VfraYbK59Ko3GMbK/DEIQmF9b2BoS5Mn3AGamp4r29V/GjeeYZszobl2HmT5A8T61mS3goNMZb2fLmdTxI1KBl7PLSxx0JGYwxGQlmFnj6QAj9pzlpb932T9gKuKtgHZdon76GYgkorWg=; c=relaxed/relaxed; s=zoho; d=iav.lv; v=1; bh=+Ze2++vyv3oBPZdXGfWiV/u+B42WjG38ObqBkLIyIS4=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.eu with SMTPS id 1797633814397636.5421726191173;
	Fri, 18 Dec 2026 23:43:34 +0100 (CET)
Date: Sat, 19 Dec 2026 00:43:33 +0200
From: Igor Velkov <iav@iav.lv>
To: Thomas Gleixner <tglx@kernel.org>
Cc: Radu Rendec <radu@rendec.net>, Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, Martin Blumenstingl <martin.blumenstingl@googlemail.com>, linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org
Subject: Re: [PATCH] irqchip/meson-gpio: Restore the channel setup after hibernation
Message-ID: <20261219-003525-re-5d8593e4@iav.lv>
In-Reply-To: <20261120-meson-gpio-hibernate-v1-1-462fdd55810a@iav.lv>
References: <20261120-meson-gpio-hibernate-v1-1-462fdd55810a@iav.lv>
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

On Fri, Nov 20, 2026 at 01:14 +0200, Igor Velkov via B4 Relay wrote:
> Save the register block in syscore suspend and write it back in syscore
> resume. create_image() calls them around the snapshot, so the image's
> own setup comes back.

Ping. The patch still applies to tip irq/drivers.

Retested on ODROID-HC4 with v7.4-rc1 (pci/next), rebooting into the
image without a power cut. Without the patch the registers came back
wrong in 4 of 4 restores: the PHY interrupt lost its polarity bit, and
in one of them the PHY and RTC channels were swapped too. Twice the PHY
interrupt ended in "nobody cared" and was disabled. With the patch the
link came back after 10 of 10. The link on this board also needs the
RTL8211F fix I posted to netdev
(<20261213-b4-rtl8211f-iner-v1-1-43b0b9e619ac@iav.lv>); the 10 runs had
it.

Igor
