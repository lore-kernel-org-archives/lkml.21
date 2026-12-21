Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797890333;
	b=0Z0gzPNiZXJUizjpNEG/niyX6iQwoHYEuCsYhvfrsJWMNHl7egUJtIzO0IbWpEkAbIpY
	 VgIY2IwHGZsm19wlPmMoPkjvG4EH8ujCpKKXV2FRJlHHhEN7W2l+So/va7lNy2iiNgvix
	 AQv+GxwHyY6S38yC3dcUG6uSSESpWnpjnnYjMVOR2hoU2Wl3ZZfgWmdSPpRxaXwM12yw8
	 nW8+QxyQ0k/0NZlMXNQ0Per2S4lKKKuQbuNZMft+nqFTGAsrJ83eaZrnTnS2yPrTnsJXu
	 cSTqTFnYmn95nwKNStxmt9HizwGkoAk/wzcAKAFo7KPAraaKDsa0Ig39AZIkL1Hn+5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797890333;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=oOuElDqqoVJ9uu3UV6Zuc+pvGJ1Bz1/7oRj/BB6CtKw=;
	b=hyeaYPK+r3XWPs2cM8e2ocL5ojS28gnVZekJ6pUx2dP1yEUzFwTfTzjrcDkrH9w/C960
	 C7SPhuK+qBxEGafWtGB9GOqvMtyfHKgcyuDs4GYgUw24ksFdt1lSfe1/NV7PB+2q5ZxAr
	 JE07tBKSEKwVWC5JViHjfpMj+1sF54kWCJwxmEujo5ovB7MbZ0MtxS57b+QDcnG7799pZ
	 B0DC1+thszoAuyS8EzfYImyF//+lb7BEoqmc8n7+TsApiwMEVJ8f4PKRQapiTWLIEpyxx
	 8SygtAVpPjWAmrgwwqMHjHR6s0H4Bsax6FaLkfLyxQJxWoS+aa9wFUzLxhdDZxnuK9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67A54606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 21:58:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67A54606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so1639745e9.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:58:52 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797890331; x=1798495131;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oOuElDqqoVJ9uu3UV6Zuc+pvGJ1Bz1/7oRj/BB6CtKw=;
        b=k2ka390ryiZEeLDI5Cz9qStS5PfqC1yzBtAXefZWufTaC8nZ3nn9ndncviPnGNwqAl
         KXdBjmBa5if75CIlyk58fBt/NxfYHoTJDqrN+f0nLFebJ9lL380E0ohC3aiZ+7D0xakW
         C9aNf5b7uqkmdTzkN07ZMKNRM6eNb7tYiXyZ8x+6wW5+SgxPOrJL1ux7mGdD43JETAFc
         odFd6H4XMcW4BKlWU2lC2rEQ/ws+4ujByq7Qr90/ShTJZzIBf7UeEwSeeGoX+FG7YdsG
         AyCYPq7vgKuieLR6jJaszORd+s6UwX1sDSdBD/JUGrmyeHA3JLzWnNAugPkQjgxukwcX
         aA1Q==
X-Forwarded-Encrypted: i=1; AL+hErHv114H+LJxFaCVfeUI78M+7KYRXY5QCrePr1bp9K5qsmzwDg05ry1KxpGYNnpqJezdEb71jxxOEMKeIyU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJxlMhfRRRgIqOJJbVJ9vdn3eOsHu83v67W5M29EVwjnZ3o4Yy
	2HTS98+r1jC8n1Sl1RG9GimBqO4Gg2zb6eZUA9PsoAHbqAqt974jIGYf
X-Gm-Gg: AZFdTZf3OIBHYewi2y1z1AmflncrmtcV3XtaSQm4pKsb3Y1EU9bhKHOxpfTVnlJGpjZ
	HT28zvPmA+mk0jzXicsVnnjp5u/NjQmrhdqqG/DIvYj56R0t6rJSVqXN+CgcDtiCb8kL9Bac60z
	ZZf1VpLBnenPI40z4B6oRUqwi8kuri8dcndWLzYtEpK7oErnCA6vLNqUHwFG+IeWtvLE9EHi0Lw
	cIScbWFJDPIDVzEEWuIWdKjgGUAfkYDsydgLBLJP9aabYXwij4bSzOUlwxQeri59Wy9Bio8kFiU
	tlndjCSk+EsR9Tb4CfL42XkFXNKPioIN/59SkUfNuRnj2npDgjiz3XKk/IXMRLeSXZliQEp/Zl/
	zijhdeDWTr9sEWGXjn3T1BlOns2jM5UG29WHUXHo/sUJBL3IaoJ6FKlPyXcwGZxGtsEgpCW1fIG
	3S43mNvpyMPDSPgdAtdHPXVgOgzOxnHsluJEFrerzToff/uqU3nP9u1D8m/ZubUI6/5uXlhEBmt
	oh9mN7n07HGZ/XVrWup9fbPbfVNeuAM2guclJmJA94mI873HNQ3fcfRpfN2lBJLnNY11Jn3Lk2C
	YQGOwzUB7llMhYcxWTgfA6Yfd0NyEAV74oYuvBCHuXPswQscNRx64jTx015bfieKHXOgmoVdHnu
	EmKWPAjJPVhpOqoEqIJhU+RgCbDVaq01/K1bJLqeCucFeEBYJVbf3HPo+8MFcAMJ6Pi8=
X-Received: by 2002:a05:600c:34d3:b0:4bd:c114:f2a6 with SMTP id 5b1f17b1804b1-4bdcf8cc1a8mr2209735e9.16.1797890330595;
        Mon, 21 Dec 2026 13:58:50 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f8c51sm244292515e9.6.2026.12.21.13.58.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 13:58:50 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Sudeep Holla <sudeep.holla@kernel.org>,
	Cristian Marussi <cristian.marussi@arm.com>
Cc: arm-scmi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] firmware: arm: scmi: quirk: Read all clock rates on Amlogic
Date: Mon, 21 Dec 2026 21:58:48 +0000
Message-ID: <20261221215848.1182615-1-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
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

The kernel reads only the first rates of a clock and then the last one,
which should be the maximum. When asked for only the last rate, the
Amlogic T7 firmware returns a wrong one: 1704 MHz instead of 2208 MHz
for the CPU clocks. The CPUs are then limited to 1704 MHz.

Reading the full list returns the correct rates.

Fixes: 26d04d592a47 ("firmware: arm_scmi: Use bound iterators to minimize discovered rates")
Signed-off-by: Lucas Tanure <tanure@linux.com>
---

Tested on the Khadas VIM4 (Amlogic T7), where the kernel log says:
SCMI Protocol v2.0 'AMLOGIC:' Firmware version 0x0

Maximum rate of the two CPU clocks, as seen by the kernel:
- before: 1704 MHz
- after: 2208 MHz

The full list has 15 rates, from 100 MHz to 2208 MHz, in ascending
order. 1704 MHz is the 11th one. With this patch the Cortex-A73 cores
run at 2204 MHz, measured with a cycle loop.

sparse reports errors for quirks.c. They are not new: sparse does not
support the __VA_OPT__ already used in that file.

 drivers/firmware/arm/scmi/clock.c  | 11 ++++++++++-
 drivers/firmware/arm/scmi/quirks.c |  2 ++
 drivers/firmware/arm/scmi/quirks.h |  1 +
 3 files changed, 13 insertions(+), 1 deletion(-)

diff --git a/drivers/firmware/arm/scmi/clock.c b/drivers/firmware/arm/scmi/clock.c
index 08f0db58661a..273ed8d864b5 100644
--- a/drivers/firmware/arm/scmi/clock.c
+++ b/drivers/firmware/arm/scmi/clock.c
@@ -624,11 +624,17 @@ scmi_clock_describe_rates_get_lazy(const struct scmi_protocol_handle *ph,
 	return ret;
 }
 
+#define QUIRK_CLK_RATES_LAST_INDEX_WRONG	\
+({						\
+	lazy = false;				\
+})
+
 static int
 scmi_clock_describe_rates_get(const struct scmi_protocol_handle *ph,
 			      u32 clk_id, struct clock_info *cinfo)
 {
 	struct scmi_clock_desc *clkd = &cinfo->clkds[clk_id];
+	bool lazy = PROTOCOL_REV_MAJOR(ph->version) > 0x1;
 	int ret;
 
 	/*
@@ -636,7 +642,10 @@ scmi_clock_describe_rates_get(const struct scmi_protocol_handle *ph,
 	 * be discovered in ascending order, lazy enumeration cannot be use for
 	 * SCMI Clock v1.0 protocol.
 	 */
-	if (PROTOCOL_REV_MAJOR(ph->version) > 0x1)
+	SCMI_QUIRK(clock_rates_last_index_wrong,
+		   QUIRK_CLK_RATES_LAST_INDEX_WRONG);
+
+	if (lazy)
 		ret = scmi_clock_describe_rates_get_lazy(ph, clkd);
 	else
 		ret = scmi_clock_describe_rates_get_full(ph, clkd);
diff --git a/drivers/firmware/arm/scmi/quirks.c b/drivers/firmware/arm/scmi/quirks.c
index f07de6b9b7f4..bef79a014492 100644
--- a/drivers/firmware/arm/scmi/quirks.c
+++ b/drivers/firmware/arm/scmi/quirks.c
@@ -173,6 +173,7 @@ struct scmi_quirk {
 DEFINE_SCMI_QUIRK(clock_rates_triplet_out_of_spec, NULL, NULL, NULL);
 DEFINE_SCMI_QUIRK(perf_level_get_fc_force, "Qualcomm", NULL, "0x20000-");
 DEFINE_SCMI_QUIRK(clock_attributes_latency_missing, "AMLOGIC", NULL, "0x0");
+DEFINE_SCMI_QUIRK(clock_rates_last_index_wrong, "AMLOGIC", NULL, "0x0");
 
 /*
  * Quirks Pointers Array
@@ -184,6 +185,7 @@ static struct scmi_quirk *scmi_quirks_table[] = {
 	__DECLARE_SCMI_QUIRK_ENTRY(clock_rates_triplet_out_of_spec),
 	__DECLARE_SCMI_QUIRK_ENTRY(perf_level_get_fc_force),
 	__DECLARE_SCMI_QUIRK_ENTRY(clock_attributes_latency_missing),
+	__DECLARE_SCMI_QUIRK_ENTRY(clock_rates_last_index_wrong),
 	NULL
 };
 
diff --git a/drivers/firmware/arm/scmi/quirks.h b/drivers/firmware/arm/scmi/quirks.h
index 11b57ffb2d4d..bb08fdac4f5a 100644
--- a/drivers/firmware/arm/scmi/quirks.h
+++ b/drivers/firmware/arm/scmi/quirks.h
@@ -49,5 +49,6 @@ static inline void scmi_quirks_enable(struct device *dev, const char *vend,
 DECLARE_SCMI_QUIRK(clock_rates_triplet_out_of_spec);
 DECLARE_SCMI_QUIRK(perf_level_get_fc_force);
 DECLARE_SCMI_QUIRK(clock_attributes_latency_missing);
+DECLARE_SCMI_QUIRK(clock_rates_last_index_wrong);
 
 #endif /* _SCMI_QUIRKS_H */

base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
-- 
2.56.1

