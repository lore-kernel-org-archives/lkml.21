Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796608243;
	b=3V2ZQsbMUfDdudORlinUqn0R1tIKrXmx0Q7CaZpIaEBrCb7e2iJMJERNUQo5LYdFcSTZ
	 YRN9/14z59BGEWJMfiparQUVU16bEJ6BGrrqFaB0ZPWuu8IxqmLDP4QnRqPvB7pHQSwgg
	 /HC6OL6BVwvgnH/lh4KsOITMtlTFTNIzbz9nhteh7cBZxjAL4CuSliZjJxMjw9RIvx8oE
	 3GfwUhwMbzjT/X1c+gaFn8TcJU8EcfDwG0Ojeu8ZB0XNbzHTT0QvIKt3jIVISf70ZH5Tq
	 9dy1LHP3yRmBHCA0j5FvEUFlAJrtypG0TS8vRc1Iq0P1fEvkkgXHVeK932Io7w2ZciA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796608243;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=XGFTSd83bkKvF0P9aNf8K+bov5Tb/oa3VibBEWaC/Gs=;
	b=GKuUredLC7TDVgFAvK1pTWBj+QzjbMD3KY3K5Oldlx0NSIHflR3zQDhwgUSyZDl8+ExU
	 DgyiWknkjf6V7eLSOyxkMDB0nPLmlmoozoISwBaeCbjNrDFxtKDVFvz+Vu/QZWtggnl2V
	 CybU8V+MRRLh94D4SoWaj8KFkC0cG9dFLR208nAKALgJX7YoAHlFKkY67fbtb1OVCGbt0
	 cannZl8qYmEv7MLkl4Bl50MRC6hig26MY6QLEmjWr+qtUS0r25Bqc4QPH+npLfBsUGMGF
	 wSyaNrYYpsUl4o7OANztYrb1QAkGdojZxVdQCRZHZXB9Kc7r0fCpPZn0sohzDWqW9TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=d0TFDAWO;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=VBz6plZs;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0115606A324
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 01:50:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0115606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=d0TFDAWO;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=VBz6plZs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796608241;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=XGFTSd83bkKvF0P9aNf8K+bov5Tb/oa3VibBEWaC/Gs=;
	b=d0TFDAWOJ8aFshcB3IiBYPptUwW4TKWuNhBFzlfJ2Rb7DibAst0k03vN6a3mYOqigOcyPN
	0JCZS5mkfweMXd1M1nbjDAJFVn/CxPwSMby39lg2y3aZrGDSR+6Vjp8O8FwNzpeRs0qcrW
	80Aq8JSzr8+9QIk9rHRmLjgQacTn0Eo=
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-281-p1OZHitEPya-q3QbfPs6WA-1; Mon, 7 Dec 2026 01:50:39 +0000
X-MC-Unique: p1OZHitEPya-q3QbfPs6WA-1
X-Mimecast-MFC-AGG-ID: p1OZHitEPya-q3QbfPs6WA_1796608239
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f26dd2165so765784885a.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 17:50:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796608239; x=1797213039; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XGFTSd83bkKvF0P9aNf8K+bov5Tb/oa3VibBEWaC/Gs=;
        b=VBz6plZsPpB8HF/4UMbnJIFZ/QIsAOPk3fgdux4XRUVzdE/uVpVq1OH6A52h6+Fugb
         In+b6J0F+IVWnT6NY1/X87ra4XLkUOvEmrfEbbXHNxWWePAi1QIC46YfJQVXIiQDD3Nv
         I/dCZ+xTUxw8qZ9QC1oTGKfrZd9ALik6fDOflCo6fKiRkH+evPzFDDoytLzmhDr6Ia46
         kbuN4VgUfqHp7pTB5nVnggBoGxr4kqzRtmJyWc3jEnDlVq6TYF+dd7+nNNU+HDV/zolP
         0bE+pdW1m68yNYKrRNrfTQURkkp+ReV1zqKOBWcKLrMcRlL0pjD2VvC916UcdXKTcN/Q
         Ng7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796608239; x=1797213039;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XGFTSd83bkKvF0P9aNf8K+bov5Tb/oa3VibBEWaC/Gs=;
        b=HXszRxqmsSFsRP1bchRSbJ/HGiQOvY5Eyo+t21bsJXik4c3uGD//26DhW8LYuVee8n
         T4D8tQ16g2qvgDLGzgKnyqMeeW/QWzaoeRvtElHcZvGqnzF0wpsTQ36dCMg6G8Lvsv9U
         51yXNXe+onC5D1wpxUG0tz+FzByjrAoTSBP5QfMtQueW+FbZiKAzEGqX6y0YlV7CXIJo
         y4yJFNiCZ5Kl+8Qx4O3vha1sPR8NlvADCFJXD3e1UUVmq6NZUthZhjFm6P6uYsOwdRmt
         0gG/6sz9OTG9s5u5O4RjmThcTDUl+pU+N4IGhMY2TBGnLHGTngUNWGvjjj7LNIRwbu3I
         TrGA==
X-Forwarded-Encrypted: i=1; AL+hErGSO2AnXT1s+boH5mKUFZb2c0Qcuzw1PHcc+gzNubIReb/HWYFD1VLSKxDZSMY2LDoQSHRJ7dIM9L4mVPg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8JKg2Wj2q8dIouyH9JQ/MoM8SqrPEaBUGCqokE1yYKFGQacEws
	fNhSEsWf9ST0jHqn5gvnwv2aYZKG0uaKHPRzqsAsHssrFnXFCFcl3gdz0OJWEjtl/ZJMjVRTo0d
	F9cWk85cedLecz9Osn00pUdoz9vxlwLnXQah5gUHcRkxXcH7JSJ9AZk6xcGXTekhI3g==
X-Gm-Gg: AZFdTZfI1ABl7hGGsw8SCOBgrtHk6pTNirW+scrL7BAznp9HAggHV7QBXBv45dZ4F4h
	GOVl/8rrHK982PxBREIAVdD6aul6gL09Qw4ZUg4/SmnN0gceW4wi871oU0yJYkjq9BleJHdgehB
	hULbebmQWzSa3bUP9OkFL8QPYccLzIIQlu+pTrweAuneL94RoJ2smhE6fWw0iSLcN644tGf+a7P
	+wIahs/loiMXLgJmY+5SlGAebD8kWuverPZPgGNADm/FUJ6O57SQhHOXqF/HdaTeZEQkAKdhZft
	JNDgloUK+dWzKpUKjmc+ezPo36t6CM5ye/z79sSW0k45hGfCkMHqOBu5464yPs/64iOwqA367AI
	hmqVE5BsnOpJ4t7ZI6GzPegpmcf6RQZEPv/ijYikqwBLF8AUSqlWNX6YdYhkMINHaqVlM0WZpOm
	L71oyO2+yTvY1S3uGPpFhDXdsvrGF63whMWm4Ei+oz9/Xqi6oN5R+mVAW7
X-Received: by 2002:a05:620a:1330:b0:93e:c12c:fbba with SMTP id af79cd13be357-94a82f283e8mr1411792285a.71.1796608238588;
        Sun, 06 Dec 2026 17:50:38 -0800 (PST)
X-Received: by 2002:a05:620a:1330:b0:93e:c12c:fbba with SMTP id af79cd13be357-94a82f283e8mr1411789785a.71.1796608238046;
        Sun, 06 Dec 2026 17:50:38 -0800 (PST)
Received: from bmasney-x1.rmtuswv.csb (c-73-183-53-213.hsd1.pa.comcast.net. [73.183.53.213])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f389ccasm805771485a.2.2026.12.06.17.50.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 17:50:37 -0800 (PST)
From: Brian Masney <bmasney@redhat.com>
Date: Sun, 06 Dec 2026 20:49:36 -0500
Subject: [PATCH v4 3/9] interconnect: allow sync_state to be called for any
 device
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
Message-Id: <20261206-clk-sync-state-v4-3-5990a685ecc6@redhat.com>
References: <20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com>
In-Reply-To: <20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com>
To: Ulf Hansson <ulfh@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
 Georgi Djakov <djakov@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Russell King <linux@armlinux.org.uk>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Sylwester Nawrocki <s.nawrocki@samsung.com>, 
 =?utf-8?q?Artur_=C5=9Awigo=C5=84?= <a.swigon@samsung.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, 
 Hans de Goede <johannes.goede@oss.qualcomm.com>, 
 Maxime Ripard <mripard@kernel.org>, Saravana Kannan <saravanak@kernel.org>
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-clk@vger.kernel.org, driver-core@lists.linux.dev, 
 linux-arm-msm@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-samsung-soc@vger.kernel.org, Brian Masney <bmasney@redhat.com>
X-Mailer: b4 0.17-dev-7ca47
X-Developer-Signature: v=1; a=openpgp-sha256; l=1865; i=bmasney@redhat.com;
 s=20250903; h=from:subject:message-id;
 bh=ssxml4z9AFw9OW1Xb24UdjP0MBOdP1Zmnnk6jU2+2rE=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLLFBK5OCl1y+Nz+c1tviq8/EB6olMQp+fuL+MJXEmuXz
 +mOXyW1tqOUhUGMi0FWTJFlSa5RQUTqKtt7dzRZYOawMoEMYeDiFICJpC5gZPhYvHBuLK+tNN8f
 rod/2q5dXnj3/+wWl6YFiVqpfx1WTfBmZOjmKOMVKY1kWSCSdOzE7r2bZqa+kzT1WbgrZH7XhgV
 OJYwA
X-Developer-Key: i=bmasney@redhat.com; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087

A single device node can be a provider for several kinds of resources
(clocks, power domains, interconnects, ...) at once, but the driver
core only allows a single sync_state callback per device. In preparation
for allowing a shared sync_state callback to be installed, let's update
icc_sync_state() so that it can be called for devices that are not
interconnect providers. In that case, icc_sync_state() will return
early.

Signed-off-by: Brian Masney <bmasney@redhat.com>
---
 drivers/interconnect/core.c | 28 +++++++++++++++++++++++-----
 1 file changed, 23 insertions(+), 5 deletions(-)

diff --git a/drivers/interconnect/core.c b/drivers/interconnect/core.c
index 802f07e806d5..88b9f5552587 100644
--- a/drivers/interconnect/core.c
+++ b/drivers/interconnect/core.c
@@ -1253,12 +1253,30 @@ void icc_sync_state(struct device *dev)
 	struct icc_node *n;
 	static int count;
 
-	count++;
-
-	if (count < providers_count)
-		return;
-
 	mutex_lock(&icc_lock);
+
+	/*
+	 * icc_sync_state() may be called for any device, including ones that
+	 * are not interconnect providers. This happens when a device provides
+	 * several kinds of resources (clocks, power domains, interconnects,
+	 * ...) and a shared sync_state callback is used for all of them. Only
+	 * count devices that are actually registered interconnect providers,
+	 * otherwise unrelated devices would bump the counter and flip the
+	 * interconnect framework into its synced state too early.
+	 */
+	list_for_each_entry(p, &icc_providers, provider_list)
+		if (p->dev == dev)
+			goto found;
+
+	mutex_unlock(&icc_lock);
+	return;
+
+found:
+	if (++count < providers_count) {
+		mutex_unlock(&icc_lock);
+		return;
+	}
+
 	mutex_lock(&icc_bw_lock);
 	synced_state = true;
 	list_for_each_entry(p, &icc_providers, provider_list) {

-- 
2.56.1

