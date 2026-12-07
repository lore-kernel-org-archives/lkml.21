Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796635512;
	b=iMtwzKT6HkKbVnppMS5irKk1tpGc6TCPRApOwBjU583++I5S0+c1PsC9PtBlwQLEBDTh
	 /UxOC05Bea7HmI8NnKBXmBCWkqUKItZRKl0aHC28PeZtzI1i9PXJUTghXeQWSUQj9bUyD
	 Bw18txHu/1TPt8n2gSiFwkjRNmKKvWfuodXWq7oBk38IckMlWpb7bJjF7PqU7xNyKuSyS
	 tm7SRWSwabk3ytkm7ET5hjUziZb4lodq9MYpIMP6C2GChVicPuBBa9JOhknqQoz7Zn0Xi
	 YC9/Z2R191d+Qu9qWXBwHoXNjvb2KS9fmkeW+jSYEsdRlDkmABlDarWCuY/hkyta27g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635512;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=+oULJ5igC7SSHESaLqJLybreXAKFU5BnhpJngmlEFIA=;
	b=45sJJ4TdASZVCrq59JbYLte12soeVsj4dowqMBhGOBedl+TaJ7A8hPaDrfIRUb59Xh7Q
	 FDX9p5jijlnXUb7PHEFo8btVWyLZjlckhHZxjUsN3nkBb6K0tjl6232W5oAlmCcOSRYw9
	 ugwdHpliPYxi4ZlsaEalKvbXvpbmkfu+GDasEg9Eay4TaaMb1KzfL5Nb5sWQ8cQQ6v9rv
	 oKzjNsA5dGfUhJ/lzvu7hMIamxnfb6ySbyurvpebExeGQcpEwjzOT7Kzm0wpG5I71TSMY
	 D4zO8+H9o1T3lNfYDmKYAkB6DQF9rbrM3PbSibw35nI1OSQ4vmq+h70k7aPXz9oYHuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b="hRgk/lKB";
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D980606A685
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 09:25:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D980606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=hRgk/lKB
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso2036655f8f.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 01:25:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796635511; x=1797240311; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+oULJ5igC7SSHESaLqJLybreXAKFU5BnhpJngmlEFIA=;
        b=hRgk/lKB+FkGwxEcBYsiaOq/faktm3hHMTstLnQXdmpn0subSQHamSo/BIZ+M8sicn
         Flldz7T65oMB1MH5/JG9LVbxS6qMwjMeFWrWMRzYyfxv+IrQStwx1bOmipDh5Q8fTMuV
         07naohIEm3ikh8cetzvt6PuU0erPV9P6sj4QX1V/fVvaPBYhmC21E0ZHdle5zy6vODKv
         Cp3yKqmD4Yk3AuY4TpilZii8bStSPhQgxT1+JuAynlXA+UHJaCaIB+8+qowvHU3ndEds
         VffY012SSFuOEjZPNvPTcJkaXzZFSO7Mpkr/WZmJBMliwZIrK74WJ4FY7oDJ+PWIjxZ0
         dyug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796635511; x=1797240311;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+oULJ5igC7SSHESaLqJLybreXAKFU5BnhpJngmlEFIA=;
        b=clC52dg3QmjLXpF4cLJXpiMeTSXE+5T3Ojb9XxVEF09XJNd6V+5cceLMuQJGtKimZt
         gIt5+nOvGuQKj7rXfurVDCE1/kvi1JLJ8Fz1XYgDiCAfbGZAeWSwAc3SFDZma4XqiuHV
         OXNY0iw4JSmGZtFtvVks6/uMPg4EX1Gps3eMpXwpKOYF8VO3dY8kiSw36QvoPmGdpHjN
         ny+nuMJVMXw3kM7U96aCTIplvcOnK90c5CI/5dxfM/WKZQ23OYMaa7H1RZYbZq2VTFLI
         kSq7jBwXpn05WpdzipbnoGFAo+hmTjcnpyPLkZX6+EFXWLSoDEDOgHPla0sS99OsCLT6
         rLMg==
X-Forwarded-Encrypted: i=1; AL+hErGtFYujhylHsbcdJOLUGnay8NE8ufVjoZa/eKq+qEPI4iF6S/H7bQJepHUnBAqPP+xV9YIUdO3iI5STVPQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Ik9jQMMqPI+tDZossWAGvnTSyEgsov2grz8YFhAUPYskwHGUM
	K8ln8HYe1RB09dCH23HYA6ZVNexsGm4crqDodnjdv2gHyQ8bobXhbiwyNmcD3lw8AdM=
X-Gm-Gg: AZFdTZeUWGPCuT5G/DNWUgnDkKYqTXc2WTCsiG3huVRnV16IPuqlfDOqu1xAPL7hV4I
	4zeB9X5uKDxJg5SXH6O2QJn1ifmEs0ZUhfdmoD3iZhMq3Dj7rAKGA+yovUCR25lcaoSyRHQKLgf
	ahDpZmlmQvwTmDbYt9XmXO0ONjXi5OAJe0iJFLKa1cNbmg2D1NTlGC1HIEHFoLDPLWehKyDF0wI
	1kyHJqtnNv7RaUtPVRSG1VIJbdsL1JTuHjx0h/ti3/CxAtmw75XPpAfVMphykJ/UJmx7IfE85ah
	iNMle4deo/7h1UhMf8Gj07mM0uWbrN5pDbFgk2fskwPk1cjzBgVZL+zbF0aptDehrRcI9QBWzoV
	6OGnigMQNpCRKsTYmup/C6hUBqwj7C54yQK0Oxb5ePUN2jI9eJo4To8NtnDgZEelcTB2REjOuU5
	l+Inn/fTP7mq3AtUFbms+SnvYxJn6JXw0yoCFd2iE/2BgNzKQybVqGL/RIUfnBZP5/bWHtXKs9r
	GubIG440zcvQOIiW3/4w0bn6HU38QtDlvZiMmU5rx87NxPZdUFOBZyqYlw+y/jq4Uq197BRFX67
	F8TWn+glQ4FeG6NqOJGQIGHMl3BmBoRORhF9YpodDBez71TZ0AMduiyUiqUNzt2nHHcmQAG/HZn
	5XWd5bOwk
X-Received: by 2002:a05:600c:828e:b0:4a2:392:9de2 with SMTP id 5b1f17b1804b1-4bbeb8ede8dmr186743555e9.28.1796635510855;
        Mon, 07 Dec 2026 01:25:10 -0800 (PST)
Received: from alchark-surface.localdomain (bba-86-98-194-229.alshamil.net.ae. [86.98.194.229])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe06edeb7sm647058565e9.11.2026.12.07.01.25.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:25:10 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Date: Mon, 07 Dec 2026 13:24:47 +0400
Subject: [PATCH v2 3/3] power: supply: samsung-sdi-battery: Set the
 charging temperature range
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
Message-Id: <20261207-battery-charge-temp-range-v2-3-63894c48af54@flipper.net>
References: <20261207-battery-charge-temp-range-v2-0-63894c48af54@flipper.net>
In-Reply-To: <20261207-battery-charge-temp-range-v2-0-63894c48af54@flipper.net>
To: Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Alexey Charkov <alchark@flipper.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3147; i=alchark@flipper.net;
 h=from:subject:message-id; bh=6PiCUJmEsx98WpIK2zGzRy9+lU0B7l80VgnrvZh3he4=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWSLVRftu8k9+ccucQndhv87709sMi1NOxp3i0N0cr4W5
 4sWJm3HjoksDGJcDJZiiixzvy2xnWrEN2uXh8dXmDmsTCBDpEUaGICAhYEvNzGv1EjHSM9U21DP
 0EjHWMeIgYtTAKb60Q2G/9HqB9XNbvc9CO/yu7NGVFUllnFT/4yZt+w7Lxv4hBU66wNVTLPtmRr
 ifdL3+fJtGaezQ1Q4F1YKnV24bofp/GlazQyMAA==
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5

Give each battery a charging range equal to its operating range, as the
firmware parsing does when charge-range-celsius is absent, since these
static descriptions skip that parsing: keep their behaviour unchanged.

Leave any correction of these limits to a separate change, but note
that they follow the charge-block thresholds of the matching vendor
kernels, which count in tenths of a degree: the -50C and -30C lower
limits look like a unit slip in the original import, as -50 there
means -5C.

Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
 drivers/power/supply/samsung-sdi-battery.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/power/supply/samsung-sdi-battery.c b/drivers/power/supply/samsung-sdi-battery.c
index 33565002ee27..da283735df3b 100644
--- a/drivers/power/supply/samsung-sdi-battery.c
+++ b/drivers/power/supply/samsung-sdi-battery.c
@@ -659,6 +659,8 @@ static struct samsung_sdi_battery samsung_sdi_batteries[] = {
 			.temp_alert_min = 0,
 			.temp_alert_max = 40,
 			.temp_max = 60,
+			.temp_charge_min = -50,
+			.temp_charge_max = 60,
 			.resist_table = samsung_temp2res,
 			.resist_table_size = ARRAY_SIZE(samsung_temp2res),
 			/* If you have tables for more temperatures, add them */
@@ -703,6 +705,8 @@ static struct samsung_sdi_battery samsung_sdi_batteries[] = {
 			.temp_alert_min = 0,
 			.temp_alert_max = 40,
 			.temp_max = 47,
+			.temp_charge_min = -30,
+			.temp_charge_max = 47,
 			.resist_table = samsung_temp2res,
 			.resist_table_size = ARRAY_SIZE(samsung_temp2res),
 			/* If you have tables for more temperatures, add them */
@@ -747,6 +751,8 @@ static struct samsung_sdi_battery samsung_sdi_batteries[] = {
 			.temp_alert_min = 0,
 			.temp_alert_max = 43,
 			.temp_max = 49,
+			.temp_charge_min = -50,
+			.temp_charge_max = 49,
 			.resist_table = samsung_temp2res,
 			.resist_table_size = ARRAY_SIZE(samsung_temp2res),
 			/* If you have tables for more temperatures, add them */
@@ -790,6 +796,8 @@ static struct samsung_sdi_battery samsung_sdi_batteries[] = {
 			.temp_alert_min = 0,
 			.temp_alert_max = 40,
 			.temp_max = 60,
+			.temp_charge_min = -50,
+			.temp_charge_max = 60,
 			.resist_table = samsung_temp2res,
 			.resist_table_size = ARRAY_SIZE(samsung_temp2res),
 			/* If you have tables for more temperatures, add them */
@@ -835,6 +843,8 @@ static struct samsung_sdi_battery samsung_sdi_batteries[] = {
 			.temp_alert_min = 0,
 			.temp_alert_max = 40,
 			.temp_max = 60,
+			.temp_charge_min = -5,
+			.temp_charge_max = 60,
 			.resist_table = samsung_temp2res,
 			.resist_table_size = ARRAY_SIZE(samsung_temp2res),
 			/* If you have tables for more temperatures, add them */
@@ -879,6 +889,8 @@ static struct samsung_sdi_battery samsung_sdi_batteries[] = {
 			.temp_alert_min = 0,
 			.temp_alert_max = 40,
 			.temp_max = 60,
+			.temp_charge_min = -5,
+			.temp_charge_max = 60,
 			.resist_table = samsung_temp2res,
 			.resist_table_size = ARRAY_SIZE(samsung_temp2res),
 			/* If you have tables for more temperatures, add them */

-- 
2.56.1

