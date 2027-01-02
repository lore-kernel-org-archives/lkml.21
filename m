Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798874329;
	b=JupBRxf2aG4VXkkAYH8HzNWD/KX8bA3WkLmWwoBT6KwndXck2QDVfxGkjpannWjcVFyR
	 BZyT96n4AR++4oH05oaK6FRnHOJvuVj6QUC9lh3IMtOaCVn2tHgtfSf09WI27N5shhkZs
	 NOMQKHVxtuiUaSbR/wHTVg5weWGfv5xGRvUhRAsWJtguhzuE/1tHWj0PgTL5eLuExctp8
	 I5MMK1RqUoBOf3wK8N24Kyc+oF4DTbAtuA5VN1BZWJR2IYg9yNH3aMQ4tvcwre2IyTw4B
	 yit55Vk0ht8Orayl57PCs6pg1huQqb2NGIdC5eHok6xsM4jwv6x5UyHXnBfwucHfpbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798874329;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ndB1xg/JqrgqpE2Y/P+B+rcoga9kun+gBRGuP6XnTCI=;
	b=LbzDdK5EZNUKQSx1eX9X0JJ6MOXoS3E5oHZSz/w9tYNLw7olG3SM40AsoGBPHBcw6pbk
	 smUjrw7HM5MXZshIsJkYgh7HoT5WS1XdOpiPCRwR9atphYQO6mTOjRFs9TUqz5IFwSRbz
	 3Qo0vtisdjugO5FVEPvOGU2f2IDjt75L0DkxrrADGdvwYGCwv7Ieokqgp+RtpBkak8j6h
	 FxqhcMSyIbE/hoy/mP71WTTXPm77+dY/QumOVFe7rmxpTAsWjYeHDWqYkLYOXMK6idJI0
	 rS/hE0LK37cEd5q00bew13eketGtDeiGjD+dGZmDlosOApJKzupooo60qvnZfSn3+UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Rm5ofsNq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IEkixVI6;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFA0F606A684
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 07:18:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFA0F606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Rm5ofsNq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IEkixVI6
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 7026kE8E578790
	for <linux-kernel@vger.kernel.org>; Sat, 2 Jan 2027 07:18:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ndB1xg/JqrgqpE2Y/P+B+rcoga9kun+gBRGuP6XnTCI=; b=Rm5ofsNqPLIS+TMQ
	+/4b4BpyjKmBSMBUrV2qWVWWatJmzCcFcCT5C/ttjwW/8waty1msihgRkenoUqnF
	YkfNycrBAr8h10RqcGtIZiaegudaxnVwPyTVrYfLfLbXgoM3en6SFgKyzpy0jxVP
	HBIZvGitIGcp0SYnpdBl5DtiQTOJD4Zgihh1hbZEfIwRCH5KSqlbTqo03hU6rU80
	9g8pYJKHxMnvYPt4XLXNokNuyl9NsPOqFcqZ4djBUc929ha3CxW904/VW7FUtzgU
	68WZZkAGe1m7zGNwFcEd8EBig30ieFXhBB8377GGOGUzczhHfVD8QBPnSeLXJ26E
	EYqPQw==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jxsm8g9d5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 02 Jan 2027 07:18:47 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e0d2faaaccso6789015b3a.1
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 23:18:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798874327; x=1799479127; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ndB1xg/JqrgqpE2Y/P+B+rcoga9kun+gBRGuP6XnTCI=;
        b=IEkixVI6hgdXZqqwIHVmjGewTcaz12OAT57x8MDPlYv76KLtjIRRJcsouoZDVwu3Md
         FhQh5OrnwtsWjsx3fM1/7wO4M7DMlBBJLz53RftkL650R4oOuQtn32cX3ivBaMJgIJTB
         2RyhFce7ZqiwFB/eWXkXExA/hAXU6FCgg6xKuMgXazrGIOGgeaMBveK8amZsMq5+ZIIT
         Gs4/vh3EGrQHaBfXOGF572+0Xpw6NkXaYpPVWjACO12FXL6pfk/tAk/rRproZ5AsxvRS
         xKCfMqWJizViJaLmwGgKkJWT/yAhfTSJdUWqIv/WSZ+JDbHkOPERDV1Aifr11RQayTCg
         5k8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798874327; x=1799479127;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ndB1xg/JqrgqpE2Y/P+B+rcoga9kun+gBRGuP6XnTCI=;
        b=yns2H+xUtxyKbkbfpN+XcGpm2NouMNaMtjGKVN+AayTPUtyAOUb72RPSJS77DuuRq0
         246myaoifjQxb6Yfv2VgCZFs1tcwDSiEEQHwzhJlPQVCKXGwsiqsXFF+MvgImY+vWOF0
         DRg0FIa0Md5Mh51QetUVD5OKtDy+MSoElKEOHW/56cs/5Xej4uutCunJa8kh77eXo2ng
         oKkrjUnFg1UBqaP38zU3Z2GEjgbBHUQU7wB/uIuEAjNeliQ2cywMJBWqFFcbhKSgqLK5
         4p0JTsSf6kvORsZdWc3nOyEwH8SXDMWjJbjLi2h5pCxdkg5dRa0wm+HA2c8YrBBJLUf1
         /ikA==
X-Forwarded-Encrypted: i=1; AL+hErHP8PznW96wsEW/x6TQ83O9wm8dz5BWXHKNgshYEexz5+IIE5na0+zoSAwf57ZlpC7vVpc45esRv0EHflI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEPZQ++arB0mUqEo5lV8ec/JzCp3E4o3Al1D2bwcKXgyOF6erYs
	yAhlokPkHqXqEGYzM/QdPuhbKox3uESxh+ra6tTWXnykbR3wXBpvxh+sULiJFwBqffvc9Mk5Nat
	jL7AEcWFEYdZlYXkl6Ngn26p73rYl236riOeQBphYb7TR2ieeztRcR2S3rv9dvDs/RQ==
X-Gm-Gg: AZFdTZePSWzKF/4jH/FNyxkKL+j/aI1NsTjIO5r7isQz6TDWBuK5e1EG/DqXVMvKuBc
	y3bvjt81dLag8z0bofZj+JEHkJg5xdr4SH8VG2R6SqLq29vY+0f/B/rESTf2lfq3DkiFiMBmBmi
	szGnWGPAxcofC2yJDv2YS+ammRe2tjgmFi0J76cWJv1bE85owP1fzvhGOCEKav/t32E+OHQ0JkL
	9fZhD8hZyjrsOUQlASdlx3HyVmnx3B9Czb+q2feWUkzaXDM0kUWa1RZ/2vZR951RgjxI7Dz5xMN
	fxPnGpgGh2ZBcNMtJWLtCdUthkKcal6+o0GmTjFrlPkFIwPJ5oHu+Ipkr2RgGhCheozPR/wWujV
	/ltpVdX3gIVzgTb0GrcMxfrsv+o91aQSpgNwwNDp7qhfdp2KbJ7paeXuGYp26RpZHoW7/Gm7ILn
	77OV5vP5cfkEYas3pipA==
X-Received: by 2002:a05:6a00:4c19:b0:8b5:94e0:91a2 with SMTP id d2e1a72fcca58-8f274d802a5mr28555663b3a.10.1798874326712;
        Fri, 01 Jan 2027 23:18:46 -0800 (PST)
X-Received: by 2002:a05:6a00:4c19:b0:8b5:94e0:91a2 with SMTP id d2e1a72fcca58-8f274d802a5mr28555621b3a.10.1798874325926;
        Fri, 01 Jan 2027 23:18:45 -0800 (PST)
Received: from hu-ffaruque-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628fc32sm29602822b3a.49.2027.01.01.23.18.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 23:18:45 -0800 (PST)
From: Faruque Ansari <faruque.ansari@oss.qualcomm.com>
Date: Sat, 02 Jan 2027 12:47:44 +0530
Subject: [PATCH v18 4/6] reboot: extend psc_reason with power-on and reset
 causes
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
Message-Id: <20270102-pscrr-framework-v18-4-51cecce4faf5@oss.qualcomm.com>
References: <20270102-pscrr-framework-v18-0-51cecce4faf5@oss.qualcomm.com>
In-Reply-To: <20270102-pscrr-framework-v18-0-51cecce4faf5@oss.qualcomm.com>
To: Sebastian Reichel <sre@kernel.org>, Benson Leung <bleung@chromium.org>,
        Tzung-Bi Shih <tzungbi@kernel.org>,
        Guenter Roeck <groeck@chromium.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Matti Vaittinen <mazziesaccount@gmail.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Sven Peter <sven@kernel.org>, Janne Grunau <j@jannau.net>,
        Neal Gompa <neal@gompa.dev>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Andrew Morton <akpm@linux-foundation.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org, chrome-platform@lists.linux.dev,
        avaneesh.dwivedi@oss.qualcomm.com,
        Umang Chheda <umang.chheda@oss.qualcomm.com>,
        Ulf Hansson <ulfh@kernel.org>,
        Sebastian Reichel <sebastian.reichel@collabora.com>,
        asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        Faruque Ansari <faruque.ansari@oss.qualcomm.com>,
        Bradley Morgan <bradley.morgan@linux.dev>
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAyMDAyOCBTYWx0ZWRfX6pXQVHmfwDTO
 BZyaJ5ghHwaBbToMYfxex4WGgcmFlhu4J3Iv6iKm+NAOyMUXhnWpmgBSqr6WdH078PXTcdGJfLe
 MMC8LbfmY01Ym5JGyEyqdbD+hSALfycNu/iyhxz1Mo1xHGPE8yPNLrrsD12pVtyoJDN1gEzOI0D
 aae73gtLHC5RX+0zOvYpsG0X2hCpBtUIzEy51h5Gbn07UyElU/F5ZtJW1NjP1Ss1rQ3lAhyFoV+
 NrHk96G/PumJoG67xXkhafI/b5zBSXVONrebO+FzW+ZTTO0bQDDLjq0qnay0XMOnHZNG5miFCno
 wCkYhROqkv3vWhL6zEl2QoQRY2ymJHxx/ExuPAIThwdBXyHapcGqhxR9dH6/3Ta3bnVfOe8bTWR
 +Hhpc7Axxq+pQvSTfcr9Ta8whUey0xZ/q0n/7QtRKgEWZI/WgUGk/K00QOpHAYpZ1YYljH7EZGZ
 Mmz+dQkvXaarOw8sT6Q==
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAyMDAyOCBTYWx0ZWRfXy8fepxlwLlDU
 doqIeqjWTKJGz8FeYBA9QTO9K89JXX5oMPjo+Zuri2Qbm7FJq7JrklnWNgq1rPnUmNAVGaUug7Q
 hfV2w77FQl531X3xAUp+H94pWeuMJdU=
X-Proofpoint-GUID: XXeeUm_0kbuWd6jvurZeBO48k9LBSTO4
X-Authority-Analysis: v=2.4 cv=M//YuCws c=1 sm=1 tr=0 ts=6b38a4d7 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=YY_-XKmoFe4A:10 a=s4-Qcg_JpJYA:10 a=6gVrcd9FczAA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=pGLkceISAAAA:8 a=OuZLqq7tAAAA:8 a=EUspDBNiAAAA:8 a=Vje9-6R8i_NmrIIDdkYA:9
 a=QEXdDO2ut3YA:10 a=2VI0MkxyNR6bbpdq8BZq:22 a=AKGiAy9iJ-JzxKVHQNES:22
 a=NWVoK91CQySWRX1oVYDe:22
X-Proofpoint-ORIG-GUID: XXeeUm_0kbuWd6jvurZeBO48k9LBSTO4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2027-01-02_01,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 bulkscore=0 phishscore=0 suspectscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 adultscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2701020028

psc_reason covered only the protection reasons. Extend it to mirror the
full POWER_ON_REASON_* vocabulary - power-on, watchdog, software,
external, RTC, reset button, CPU clock and crystal failures - so a
provider can report why the system last powered on, not only why it was
shut down. New values are appended to keep the existing numeric ABI.

Co-developed-by: Oleksij Rempel <o.rempel@pengutronix.de>
Signed-off-by: Oleksij Rempel <o.rempel@pengutronix.de>
Reviewed-by: Matti Vaittinen <mazziesaccount@gmail.com>
Reviewed-by: Bradley Morgan <brads@mainlining.org>
Signed-off-by: Faruque Ansari <faruque.ansari@oss.qualcomm.com>

changes v16:
- Add Reviewed-by tag from Bradley Morgan.
changes v15:
- add a static_assert() tying ARRAY_SIZE(psc_reason_descs) to
  PSCR_REASON_COUNT, so a future enum addition without a matching
  table entry fails the build instead of silently reading a hole
  (Matti Vaittinen)
- Add Reviewed-by tags from Matti Vaittinen.
changes v12:
- new patch
---
 include/linux/reboot.h | 34 +++++++++++++++++++++++++++++++---
 kernel/reboot.c        | 12 ++++++++++++
 2 files changed, 43 insertions(+), 3 deletions(-)

diff --git a/include/linux/reboot.h b/include/linux/reboot.h
index b0fac2258413..a3ca139f48c1 100644
--- a/include/linux/reboot.h
+++ b/include/linux/reboot.h
@@ -227,9 +227,28 @@ extern void orderly_reboot(void);
  *	notify value ACPI_NOTIFY_CROS_EC_PANIC on ChromeOS EC hardware); the
  *	kernel only relays that report, see cros_ec_lpc_acpi_notify().
  *
+ * @PSCR_POWER_ON: Regular cold power-on (e.g. via a PMIC power-on request).
+ *
+ * @PSCR_WATCHDOG: Reset caused by a watchdog timeout.
+ *
+ * @PSCR_SOFTWARE: Software-initiated reset or reboot.
+ *
+ * @PSCR_EXTERNAL: Reset asserted through an external pin or reset input.
+ *
+ * @PSCR_RTC: Wake-up or power-on triggered by the RTC.
+ *
+ * @PSCR_RESET_BUTTON: Reset triggered by a user reset button.
+ *
+ * @PSCR_CPU_CLK_FAIL: Reset caused by a CPU clock failure.
+ *
+ * @PSCR_XTAL_FAIL: Reset caused by a crystal oscillator failure.
+ *
  * @PSCR_REASON_COUNT: Number of defined power state change reasons. This
  *	value is useful for range checking and potential future extensions
  *	while maintaining compatibility.
+ *
+ * The reasons mirror the POWER_ON_REASON_* strings in
+ * <linux/power/power_on_reason.h>; keep the two in sync when extending.
  */
 enum psc_reason {
 	PSCR_UNKNOWN,
@@ -238,9 +257,18 @@ enum psc_reason {
 	PSCR_REGULATOR_FAILURE,
 	PSCR_OVER_TEMPERATURE,
 	PSCR_EC_PANIC,
-
-	/* Number of reasons */
-	PSCR_REASON_COUNT,
+	/* Append new reasons here; the numeric order is ABI. */
+	PSCR_POWER_ON,
+	PSCR_WATCHDOG,
+	PSCR_SOFTWARE,
+	PSCR_EXTERNAL,
+	PSCR_RTC,
+	PSCR_RESET_BUTTON,
+	PSCR_CPU_CLK_FAIL,
+	PSCR_XTAL_FAIL,
+
+	/* Number of reasons. Must remain the last member. */
+	PSCR_REASON_COUNT
 };
 
 const char *psc_reason_to_str(enum psc_reason reason);
diff --git a/kernel/reboot.c b/kernel/reboot.c
index b93da3ebe96f..5cda915a28c9 100644
--- a/kernel/reboot.c
+++ b/kernel/reboot.c
@@ -7,7 +7,9 @@
 
 #define pr_fmt(fmt)	"reboot: " fmt
 
+#include <linux/array_size.h>
 #include <linux/atomic.h>
+#include <linux/build_bug.h>
 #include <linux/console.h>
 #include <linux/ctype.h>
 #include <linux/export.h>
@@ -1117,7 +1119,17 @@ static const struct psc_reason_desc psc_reason_descs[] = {
 	[PSCR_REGULATOR_FAILURE] = { "regulator-failure", POWER_ON_REASON_REGULATOR_FAILURE },
 	[PSCR_OVER_TEMPERATURE]	 = { "over-temperature",  POWER_ON_REASON_OVER_TEMPERATURE },
 	[PSCR_EC_PANIC]		 = { "ec-panic",	  POWER_ON_REASON_EC_PANIC },
+	[PSCR_POWER_ON]		 = { "power-on",	  POWER_ON_REASON_REGULAR },
+	[PSCR_WATCHDOG]		 = { "watchdog",	  POWER_ON_REASON_WATCHDOG },
+	[PSCR_SOFTWARE]		 = { "software",	  POWER_ON_REASON_SOFTWARE },
+	[PSCR_EXTERNAL]		 = { "external",	  POWER_ON_REASON_EXTERNAL },
+	[PSCR_RTC]		 = { "rtc",		  POWER_ON_REASON_RTC },
+	[PSCR_RESET_BUTTON]	 = { "reset-button",	  POWER_ON_REASON_RST_BTN },
+	[PSCR_CPU_CLK_FAIL]	 = { "cpu-clock-failure", POWER_ON_REASON_CPU_CLK_FAIL },
+	[PSCR_XTAL_FAIL]	 = { "crystal-failure",	  POWER_ON_REASON_XTAL_FAIL },
 };
+static_assert(ARRAY_SIZE(psc_reason_descs) == PSCR_REASON_COUNT,
+	      "psc_reason_descs[] must have an entry for every psc_reason");
 
 /**
  * psc_reason_to_str - Human-readable label for a power state change reason.

-- 
2.34.1

