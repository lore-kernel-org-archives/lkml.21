Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.126.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798237600;
	b=ZvqHpvoaxD1l8/eRxbMjFfn+G1Y1tvQrMY93ihDkDa+btUInFlvd9ReNiwms6i5KlxQ/
	 1SGAqtlsSYC4+ectTsXtycjLT8ALKCCVMV9r2nLyphekZVyGBrQHBkz9LDEAl64Q8Tg8r
	 VO2CNP5POtqrhVMMA1uah9LtJWc1h7ZPhAE3/Cutc5Vw5JVTBaNVmfZ7t8fbi7Y4Juioj
	 K8TGOR0x8b7MFq7FK71pKcxFZe4h0Ps++lmGinrrKzKAAl1/OHNnsP/+Pm5DbneqgcS0t
	 vpWmfXppuxdFYKyyv4NaV/ZQ/R1P4Qyw3WkIi1kYecV+9qURfeSt+Sp/waKAYKa1Y2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798237600;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=AjrMAOPs7a4dzljAKvYYwmjlWmV3iIGK9gxlp8AhUB8=;
	b=2T/Lmqj+NfWCUkaGckqsSBWlyzo6BMfUMKJzoJedH+E3Q3iiY3f+6FkqX1xF98RlzHy7
	 2kCbX8Ry1mRFQj1EN61fXYDongD1MSAtS+EpUxJx7q2d0FGFAQrHvppRqp7ZMUjXcvpcG
	 KS7NCVK+j9b21pduJQylusIS9zUvBY7y/d/BJ9H2PRhCIgJ0NUrD6PB9ytKO92qeY6krG
	 scZMi5JCn1GfVIUkry4dR+bkSPehvbqmyjHTdXBg/8iUxHeYgecn28JDyW6S8U36SS0gz
	 0s/iu3ypxqIS1adBEueGrMub6T78S2amR48+0LhIOg499OPaUo5vrRBg13HireK6J1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jonasjelonek.de;
	spf=pass smtp.mailfrom=jonasjelonek.de;
	dkim=pass header.d=jonasjelonek.de header.i=jonas@jonasjelonek.de header.a=rsa-sha256 header.s=s1-ionos header.b=WDj34Vos;
	arc=none smtp.remote-ip=212.227.126.135
Received: from mout.kundenserver.de (mout.kundenserver.de [212.227.126.135])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09819606A33E
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 22:26:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09819606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=jonasjelonek.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jonasjelonek.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jonasjelonek.de header.i=jonas@jonasjelonek.de header.a=rsa-sha256 header.s=s1-ionos header.b=WDj34Vos
DKIM2-Signature:  i=1; m=1; t=1798237598;
 mf=PGpvbmFzQGpvbmFzamVsb25lay5kZT4=;
 rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
 d=jonasjelonek.de;
 s=s1-ionos:rsa-sha256:I2nO7XENKXSwy08Uyvg2/NTipkOn
   /JpzORVAh3d1QvpKYxYBe+uwhFalvPvgHaLGszUVFGmxNLaunOIAB3WKROkANTmiVu2rLqsFndQ
   mqxNAaRCMyiiB4I9H6i0tr8l1vIC2Uw058AnIPFduCczZkU9t18W360HAOvKBTSaYVWObr84Xmn
   T+FVDZHF+8IYNYMerrcsvxKB5tnSaxYKFLfPC2l0ayXv/pNg16+wlNP8czv3qhjwefKR48B5RFI
   8xleC4ts1G3SpOWT6C0o4g8W2mNzyppMOvlMqjRBsR4UjDeSeOJhZUCMqOIpRmeEWVTlIODGIQk
   gwmlywDnvv6MSg==;
Message-Instance:  m=1;
 h=sha256:
   BT6CoNQ1wIshDXgA9SJB01s6X0oUMk6ubD95UySLLDk=:
   SFRdB7j6waqbKLjZhnxaGdvIeyrYJIJVhvz7kB//bJI=,
  sha512:
   YXtP5628eLx9z901IwXDvzT+9CxRMPSwWHcLRIesgofyqujztziWGM3flFcVQzpOoGYXrEePMJGuqI59p09GpQ==:
   ZNiCHw6NEp+1QDZyrtVndqdON7EBF0+rxwUQ+ov/S0JfU3N2OxY1S1UsnjKRYx0NVkpD/r8aWDO46gEMyafECQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jonasjelonek.de;
	s=s1-ionos; t=1798237585; x=1798842385; i=jonas@jonasjelonek.de;
	bh=AjrMAOPs7a4dzljAKvYYwmjlWmV3iIGK9gxlp8AhUB8=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=WDj34Vos1S2GMCEX3cvHp60jAULdZKHz9QtKdlF01udLPIUDsg6x/AWtiuInAyaE
	 KDsCysIvDn657t7uvF6FLOoFZczssyTbqzdp5S02ggUiHS28zbJWNarLEp/wWPsRu
	 uQf5CkkQxklKof15HhfsmV4IE05EPhzfd4Y1XqN+WFlfUwjifgLvpOU+FYXxpr6PD
	 iD7GzMoDoI4fWC7lwtjzN0HM0Ig60iRw2aRFBypC26oiIoj3VIonOpNALxwuxbHpL
	 4K/5+lmVGNNXrTfOrRGCZEsQ4Ju5K5htLN01XnmWfTdKVSOPamE9Ev83Y/lzcgCl5
	 Ow/2ZGGeW/vVBxhSFA==
X-UI-Sender-Class: 55c96926-9e95-11ee-ae09-1f7a4046a0f6
Received: from client.hidden.invalid by mrelayeu.kundenserver.de (mreue012
 [213.165.67.97]) with ESMTPSA (Nemesis) id 1MPaQU-1y2cVP0MjK-00OIcJ; Fri, 25
 Dec 2026 23:26:25 +0100
From: Jonas Jelonek <jonas@jonasjelonek.de>
To: Chris Packham <chris.packham@alliedtelesis.co.nz>,
	Andi Shyti <andi.shyti@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-i2c@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jonas Jelonek <jonas@jonasjelonek.de>
Subject: [PATCH v3 2/9] i2c: rtl9300: initialize hardware before registering adapters
Date: Fri, 25 Dec 2026 22:26:04 +0000
Message-ID: <20261225222611.470496-3-jonas@jonasjelonek.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261225222611.470496-1-jonas@jonasjelonek.de>
References: <20261225222611.470496-1-jonas@jonasjelonek.de>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:mq0N/39g4zA4oq3Nj3sDMlZEXGiilN9i/y/4tzuPOQ6u+gB60Cy
 dHYnrqKr3ekuWXWopbSIA0fLl4kfFA0aBNc03Lc78j7ghlrfu8AbWjXv8iDr0FswTL8rRLl
 KWpbG9pRbh+dE5fxghXZIbFqpZEnTdNbMA+fRmlKSckVjhGWR+f8T36GU5tCKtETX3+lf11
 0FUW8bKvYFRggbLsWigmA==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:QyDCH0hppBQ=;/jh7UGEKQX2skRMsVdtpfmjOG25
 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

Adapter registration can probe clients and initiate transfers before it
returns. Calling misc_init() afterwards leaves those transfers running
before the read-format or clock-extension setting has been initialized.

Initialize the hardware after enabling the clock but before registering
any adapters. This also reports initialization errors before adapters
become available to clients.

Fixes: d5b4fd6ed8ea ("i2c: rtl9300: do not set read mode on every transfer=
")
Signed-off-by: Jonas Jelonek <jonas@jonasjelonek.de>
=2D--
 drivers/i2c/busses/i2c-rtl9300.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/i2c/busses/i2c-rtl9300.c b/drivers/i2c/busses/i2c-rtl=
9300.c
index 1130d241aeda..a9570a37b87f 100644
=2D-- a/drivers/i2c/busses/i2c-rtl9300.c
+++ b/drivers/i2c/busses/i2c-rtl9300.c
@@ -522,6 +522,10 @@ static int rtl9300_i2c_probe(struct platform_device *=
pdev)
 	if (IS_ERR(i2c->clk))
 		return dev_err_probe(dev, PTR_ERR(i2c->clk), "Failed to enable i2c cloc=
k\n");
=20
+	ret =3D drv_data->misc_init(i2c);
+	if (ret)
+		return ret;
+
 	i =3D 0;
 	for_each_child_of_node_scoped(dev->of_node, child) {
 		struct rtl9300_i2c_chan *chan =3D &i2c->chans[i];
@@ -556,10 +560,6 @@ static int rtl9300_i2c_probe(struct platform_device *=
pdev)
 			return ret;
 	}
=20
-	ret =3D drv_data->misc_init(i2c);
-	if (ret)
-		return ret;
-
 	return 0;
 }
=20
=2D-=20
2.53.0

