Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797398383;
	b=4ahNx1QIk6CsFEZE2Nk5wlOIqixCHELcVifwXYHSTtR0FE40HQG80SrXLU3OPd9RKO1I
	 D5a4hdJ8su8sR8djUae3aBOG3ljw8u0tYYkYxxiEbIzN3Vud5nnzDQPBHHAzRK29RRCxY
	 os4odunHCMyLZIqvXOz/ek20g9n7bDxM8WKiEh323Nr1CE9Sv0IvW6NIiN1EU8ILpKSmm
	 H9lBj4MqelwUBoFvmucU89Nsr55X9UJlTfkdoEFA8lGe+YNi9tlUnnwZI5a0ljlAeZjlR
	 zsqn9mi5bwqTdUW6i8TefCdb+0In4ykFlWrzVg12a0EwPSyY1OWK0nmlz/Wp2k1RUGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797398383;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=YVZYlVc3aprG7zQ0pLdianZZ3gvkFY+aEIdCs6txMUM=;
	b=P5nUEt1H6fYZFz4g6wFvdjCqCwck7NRFCXlQ56BLjsVN5pYVa4p7GEN5ZHb8FM+UJSrE
	 EFH5Dmhhgl5C+usNL2Rd+L78M0UhEdAwTEWqDI9brbNil9XuhKM1OLz1bFXsqdzk5fs8x
	 59Iu8RKDktF8erXiJvZKRRU6lpmw8OjhZDqBHrvdpvkDktjh84DGsIEoiPp8filsmP730
	 A5ZRCrXsv7rUoPCDOgKOhpPEjmyl2zsgRLFSzmjqV7Iuxk9Mqun+thI7zilPqLKQPnYf/
	 T9yz6exxc9IthVCPW+0K01sFhWqM65BojRtML1KQ7VAK43IzTcB5fU2vdKalewYXc+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="bEY/BiTz";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GnF8OyOZ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03345606A32E
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:19:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03345606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bEY/BiTz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GnF8OyOZ
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG3KneT3169477
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:19:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YVZYlVc3aprG7zQ0pLdianZZ3gvkFY+aEIdCs6txMUM=; b=bEY/BiTzayp701N9
	3eacS62zJ69GVx5wOyg8McQ+9EMFNi2pH1/3EfIRX+TBt+c8zmq3QdE8i2hlVwYA
	TGMtzaAC6wjuWNLU+JfLgRjqQu9Oi8HAIEsx3SYNbawNcH1cPLnWcFCSVno5JIj3
	ZOejg94d26GsQ/wCSaAKTQAYEgoz7ZUWssDWcHiTzjyT6CjF+hMmnKFULw1THeCA
	rfRNN49QRC5wcolpjXQgDR7SWzfOe8Ulnuc41y1HnC8Onf/gSyvSkinPUbjLmjDN
	s5nnb+XIPBfnVrq9r/p7M5t5sYFC0+pZyCOCAl4FtYuGizMn0+d5dvQbWJfH4DYR
	u3Ne4w==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkb1f22rb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:19:42 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b421417c3cso1818506a91.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:19:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797398382; x=1798003182; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YVZYlVc3aprG7zQ0pLdianZZ3gvkFY+aEIdCs6txMUM=;
        b=GnF8OyOZPJc5OUhp2suEfkuxs3/NG4A8DowQ5PEF7nIdCMm0pW5GKf0SsK8NfTEpaA
         r9CSgxMU6VFxYCosI8cys3/lZ9SjJIJvOAJCbBX7VB0ZvGvUzOmeZw6DE4Tu3lJYmkmu
         PQBiRovcDOvIJdQoV927L+dsMHKGTj7v0ROMRMt1GwKbdtti0ZAIhBBsr3NAmhJoe8sd
         wmA+BW43xvSh6/Ohn2Q0u+bY53ikVXtygoB4vqhJwOy1p1BERU+RMngWY1eGY9q/Q+2Y
         irjP4TkhZq0FTAv2ndb4EGMlWk+VeFSB4UlMo21i/mpdEHiOxuoFAx/6jzTu0XaoBFct
         zv3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797398382; x=1798003182;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YVZYlVc3aprG7zQ0pLdianZZ3gvkFY+aEIdCs6txMUM=;
        b=GepyWBkoAwlc5N7HJkyobfJOOc5PAJDpUX0D/BAbpZoJHMsjKdrWnfA3OA3NA/JIW/
         9KMrWvQEs2u2kt7arg/r0oBgO1LNCePjRRhdbDn8HHaIMLw2x75WMGC9s5CrJk3YK3BF
         WPq40qAvYkuEea/aLmXTENvCmOt/z5M4fOfTFuIUVz79+jNFXLPZyAbgZGzxtDiGwBDV
         vSkNVIMfZ1MBFesU+RGk2oiRmm9FDhNLAGoLahxhvY7QxKmh9+4pdkEptkP8kHJlXMTj
         4vGxRjMEV/D7A/ihmh4EUnvXHu6z9wyr/h1+7YFM7dWQIgXnAnDcIf01Vg37hG6+RuSx
         iOug==
X-Forwarded-Encrypted: i=1; AL+hErHrwRD70MqaZ8k76alzQL5D33Nm3OtbZkHbu9v90aptqicw/2Z8k4enAm9w6JeWzKVPZte387Qgp5qUHHw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGU5jVHtQPyFrwBteJicLTvzwCKoCWoRczU2P2nktYzjgchJxhV
	3sq01fJtYAAM7KuqVroGVVVOK+RgQrIw4/Aj3nuDQHzWorfGAVwSQSlMgAkzCwv2JFcELWUUwYW
	d0Qj2tobcqkCEJyulU0uLoAsSg503T8oYUUQtDTtE7ho2Bwmxdq/rHa/yO4CCVdXDtVE=
X-Gm-Gg: AZFdTZeWhPFz1qZ2fiHXGrmzyfKimLFwhavh57ie5/JKFu1cxrUyQ1y0op3UU5KZurg
	iu1PquNJcEeEDZNzsKJn7H96DHrc1XsGsW6nPjYqKaJuzkRD07ggn1dQtuvcHOlv1ghw0B3r90W
	XjUh27V5egqg+0ZEoU6h6P/l3juLqad5W73LJGfm3c6DtPpgHdRQgIZFFsPxdyqrgU8d0fmx3hR
	7Yme2TxYAp+5U/iAmbs3LxtBBdISH+NWrJoKxQMvnDSpapop1SeBW4wSLK1iZC+5SZN874YUquj
	t+6VtleIFE8DiRrz4gQ5JznqWDENfDlctYcLEVDRGsgpUfQMHeC8rsb4/fZAMPmPvli7rtibwmw
	ovacIr6VBj/XLizEEw7stPNIzy30JyzAm6amCc+uM2KevMJN5g0ud1nn2pxZaxmNlPfI2zvS7n3
	jvQW9euCcL8cc8F78ZFvLLxnj+QVBt8j7r/Iye5DQEJPAxodNSPA==
X-Received: by 2002:a17:90b:35cb:b0:3b4:1b37:ac89 with SMTP id 98e67ed59e1d1-3b94c93d204mr868309a91.34.1797398381443;
        Tue, 15 Dec 2026 21:19:41 -0800 (PST)
X-Received: by 2002:a17:90b:35cb:b0:3b4:1b37:ac89 with SMTP id 98e67ed59e1d1-3b94c93d204mr868286a91.34.1797398380720;
        Tue, 15 Dec 2026 21:19:40 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b9a35csm6998323a91.0.2026.12.15.21.19.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:19:40 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 13:18:53 +0800
Subject: [PATCH v26 3/8] coresight: tmc: add a function to switch the ETR
 to a free etr_buf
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
Message-Id: <20261216-enable-byte-cntr-for-ctcu-v26-3-56c63b2edb47@oss.qualcomm.com>
References: <20261216-enable-byte-cntr-for-ctcu-v26-0-56c63b2edb47@oss.qualcomm.com>
In-Reply-To: <20261216-enable-byte-cntr-for-ctcu-v26-0-56c63b2edb47@oss.qualcomm.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>,
        James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>,
        Alexander Shishkin <alexander.shishkin@linux.intel.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>,
        Jie Gan <jie.gan@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Mao Jinlong <jinlong.mao@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>,
        Yuanfang Zhang <yuanfang.zhang@oss.qualcomm.com>
Cc: coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com
X-Mailer: b4 0.14.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797398354; l=4845;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=4E1HPuN0FAeCqrEUgd/hm8YjB4MUWwXIGavJTJwSDN8=;
 b=tCV2AbAcdd5IkA7znIs6ENYv4NswJLuK/k0UAcoYF84LfbNE7uSTbWsHWNZ4S5Ns0PhfhXOtg
 M9AB3vDtGwkCmrNOWY15VAADiY9p/EX1zli86zDJCkOi/N8iVfk+4wc
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Proofpoint-ORIG-GUID: 5zJMN_fNImeZxBWOE3cih3SWSJxo13FX
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAyMCBTYWx0ZWRfX2tU8Qva9eWPf
 OYOlLUjcMrLt8f4WZAMP3EiXszSVW4Rcn5WnroV92Jhy1WUHcgfmaiBn+W8UF5HgkEK3MfJBGZ4
 5z/8aGKjejo0xC5RpIQWTpfKvx1VHxBEwMZf1ctcma9WQX/8VJjRlD1MU833P0dOAdngYJa+VIR
 xSF9IqZmaEgs1ZO1fzQH5Cy0QQMcers2ECH14Walij84/ZmtFV9pHkyDDalh730LC96n7EO1uIk
 b6GHd9/ia1+Z0Z/PXswTdw8qztY9y2RavVtRJMObL+X/5b4+iKhZ2YXSkK+LEn56cH+SEYHtOg2
 vdesHOtIA4HtFZMfDhQfkoqZ4tFJNsge4kFL/R6Mjg9xVvsnY7AGNRMJ5fvaoj2dD7jqJUZ2UOY
 Tt2Rlvju5z8nlycyOM6yg2A6liV0q1lqL5V80QYAeyIhEKNDtOY678//57DoDSdz3Z+j0u4k9ON
 0pwsXBd5QKoCF/eS3pA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAyMCBTYWx0ZWRfXzN0siQkIbIP8
 u3Ex+IeuvUf7MMSwGzULxmXbDybY8gW2a06iWb7zTtexc8Z5anczRp9dl05ZSJR6JIJkl47UIVR
 fF9TfnuLJCG0OlviUBjDBe4DL3Wax9A=
X-Authority-Analysis: v=2.4 cv=HvbjiETS c=1 sm=1 tr=0 ts=6b221f6e cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=XrOnqjNa2oMXnLqE:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=z-iXM9TJyjA7tvrExkUA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-GUID: 5zJMN_fNImeZxBWOE3cih3SWSJxo13FX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 clxscore=1015 malwarescore=0 phishscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160020

Add tmc_etr_switch_buf_node() to switch the ETR to a free etr_buf of the
etr_buf_list without disabling the sink. It returns the node of the
switched out etr_buf, so its synced data can be read while the ETR keeps
tracing into the new one.

Stopping the ETR, swapping the etr_buf and restarting the ETR have to be
done in one critical section. Otherwise tmc_disable_etr_sink() can run
in between and leave drvdata->etr_buf out of sync with the hardware.
Provide the sequence as a TMC helper, so callers don't need to know
about the locking of the ETR state.

Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
---
 drivers/hwtracing/coresight/coresight-tmc-etr.c | 70 +++++++++++++++++++++++++
 drivers/hwtracing/coresight/coresight-tmc.h     |  4 ++
 2 files changed, 74 insertions(+)

diff --git a/drivers/hwtracing/coresight/coresight-tmc-etr.c b/drivers/hwtracing/coresight/coresight-tmc-etr.c
index c32cec14477d..d9073d3890a2 100644
--- a/drivers/hwtracing/coresight/coresight-tmc-etr.c
+++ b/drivers/hwtracing/coresight/coresight-tmc-etr.c
@@ -1224,6 +1224,76 @@ static void __tmc_etr_disable_hw(struct tmc_drvdata *drvdata)
 
 }
 
+/**
+ * tmc_etr_switch_buf_node - switch the ETR to a free buffer of the etr_buf_list.
+ * @drvdata:	drvdata of the TMC device.
+ *
+ * Stop the ETR, hand over the current buffer for reading, switch to a free
+ * buffer and restart the ETR. All of this is done with @drvdata->spinlock held,
+ * so it can't race with the sink disable path.
+ *
+ * Return: the node of the switched out buffer, or NULL if the sink isn't in
+ * sysfs mode or has been shut down, there is no free buffer, or the ETR fails
+ * to restart. The ETR is left untouched in the first two cases. If the ETR
+ * fails to restart, the switched out buffer is kept as the current one.
+ */
+struct etr_buf_node *tmc_etr_switch_buf_node(struct tmc_drvdata *drvdata)
+{
+	struct etr_buf_node *nd, *curr_node = NULL, *picked_node = NULL;
+	unsigned long flags;
+
+	raw_spin_lock_irqsave(&drvdata->spinlock, flags);
+	/*
+	 * tmc_shutdown() stops the ETR and resets drvdata->etr_buf with the mode
+	 * left as sysfs, don't sync or restart it then.
+	 */
+	if (coresight_get_mode(drvdata->csdev) != CS_MODE_SYSFS ||
+	    drvdata->etr_buf != drvdata->sysfs_buf)
+		goto out;
+
+	list_for_each_entry(nd, &drvdata->etr_buf_list, link) {
+		if (nd->sysfs_buf == drvdata->sysfs_buf)
+			curr_node = nd;
+		else if (!picked_node && nd->free && !nd->reading)
+			picked_node = nd;
+	}
+
+	if (!curr_node || !picked_node) {
+		curr_node = NULL;
+		goto out;
+	}
+
+	__tmc_etr_disable_hw(drvdata);
+
+	/* The switched out buffer is free again once it has been read */
+	curr_node->free = true;
+	curr_node->pos = 0;
+	curr_node->reading = true;
+	picked_node->free = false;
+	drvdata->sysfs_buf = picked_node->sysfs_buf;
+	drvdata->etr_buf = picked_node->sysfs_buf;
+
+	if (__tmc_etr_enable_hw(drvdata)) {
+		dev_err(&drvdata->csdev->dev, "Failed to restart the ETR\n");
+		/*
+		 * The ETR is not programmed with the picked buffer, and it may
+		 * retain the pointers of the switched out one. Keep using the
+		 * switched out buffer, so a later sync matches the hardware.
+		 */
+		picked_node->free = true;
+		curr_node->free = false;
+		curr_node->reading = false;
+		drvdata->sysfs_buf = curr_node->sysfs_buf;
+		drvdata->etr_buf = curr_node->sysfs_buf;
+		curr_node = NULL;
+	}
+out:
+	raw_spin_unlock_irqrestore(&drvdata->spinlock, flags);
+
+	return curr_node;
+}
+EXPORT_SYMBOL_GPL(tmc_etr_switch_buf_node);
+
 void tmc_etr_disable_hw(struct tmc_drvdata *drvdata)
 {
 	__tmc_etr_disable_hw(drvdata);
diff --git a/drivers/hwtracing/coresight/coresight-tmc.h b/drivers/hwtracing/coresight/coresight-tmc.h
index ff2dbd85415e..917f88ccc00c 100644
--- a/drivers/hwtracing/coresight/coresight-tmc.h
+++ b/drivers/hwtracing/coresight/coresight-tmc.h
@@ -212,12 +212,15 @@ struct tmc_resrv_buf {
  * struct etr_buf_node - node of the etr_buf_list
  * @sysfs_buf:	Allocated sysfs_buf.
  * @free:	Indicates whether the buffer is free to choose.
+ * @reading:	Indicates the buffer attached to the node is being read by
+ *		the user.
  * @pos:	Offset to the start of the buffer.
  * @link:	list_head of the node.
  */
 struct etr_buf_node {
 	struct etr_buf		*sysfs_buf;
 	bool			free;
+	bool			reading;
 	loff_t			pos;
 	struct list_head	link;
 };
@@ -467,5 +470,6 @@ struct etr_buf *tmc_etr_get_buffer(struct coresight_device *csdev,
 extern const struct attribute_group coresight_etr_group;
 void tmc_clean_etr_buf_list(struct tmc_drvdata *drvdata);
 int tmc_create_etr_buf_list(struct tmc_drvdata *drvdata, int num_nodes);
+struct etr_buf_node *tmc_etr_switch_buf_node(struct tmc_drvdata *drvdata);
 
 #endif

-- 
2.34.1

