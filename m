Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593741;
	b=R6WYPwFWpMxRtk6BseX67J98nR+Qn4lpqMM+yGTWyRq978Ufv95AYqyrAVUK7yb++VJi
	 oH+BHaFtePevkYi3f6irwh01nWOZeFogOL/0acz+KETOqasnSOJjYgHRaUYAQ6Ee03fFv
	 clxQSoBP/BP3pK0FwjHZV6/cf3nzQH5vdkpVFBjHh3g7Rcjyf5BEt+lnB/oguAFKpZKbQ
	 vR+E2RgKJ5AP0c5Ojq5lkNiAEID232x+gY2ZnH9LN7wz53g0blXe9TFWXki4sMP7TP0Y7
	 bGTgQxlBAIQHTseQXzFzfwk9TaRyHTFKFeprRP2ALFU0HsmlXpEKgUTaClgb6L38DBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593741;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=wyqtdPdlkaZ7G2VJn/lOl6OrsYezHZilx+jqG1dieqI=;
	b=s0K5q++xRWHx40JwKlFm8uCjMrUqsl34BwX6TGUrfwOvzV3ZHb544qhTYJchDoWKySVh
	 Hpe0hp+Ja2nrI3H413yCvHyTCPCYRGoKmO7cI4vJAEySnqae2pcuiAQGRLGaVnPwMazIe
	 miFALjB6OAU+oJ6b4sPaLU/KWdazRMsd9YU9IEUy7fE/WOxfRXre7WA81ix8QKe1hBZrq
	 CdAqrXGH/BUJsvJJo8ehJoXyxG25oQyHKh2cW8Gm+dO24+fLQPX1sOiLQLQzQCAEDuMpx
	 V24GYTyYrhJHG+O9TB1aNiyJOe8C9k45yTqNWZPZaCuVSXTgx0pC8D371qBBnaJojEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TESiaZyS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UgR390y+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3133F606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:35:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3133F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TESiaZyS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UgR390y+
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QCsQ480264
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:35:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wyqtdPdlkaZ7G2VJn/lOl6OrsYezHZilx+jqG1dieqI=; b=TESiaZySlyNVYVe9
	FvIMuVmIb5Z4NzYoL/zz3WocSelRB8CiedWdvmjSKt2olGuHVP74hV66bdO+EOe4
	IwVzljxijhOA1z2m3K8Z1OMUE1CrJYidm9sNJM43p97rWoQ7nJXG7OQ3YLvq8G05
	JmPVrsgOPHIexKN3GVJEsngQBIRx5PntnWD0XMaJS7286zRybChi3ubxgT3DMWGZ
	fEszRzF0cmle1h0gfpI/YB2JQrBRbKXXK5nLT3EZZJpDmp1F9MzBHqiKvy3T1oC9
	eccTI1kWvkz8sU0DWQ7POnFHEUt/BmFGwzhFo53Ay27MND2YGm8ovmgB2Uzg/DjW
	K5CRkQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7hbetq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:35:40 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-389f9f0bdaaso4516089eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:35:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797593739; x=1798198539; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wyqtdPdlkaZ7G2VJn/lOl6OrsYezHZilx+jqG1dieqI=;
        b=UgR390y+Cc16+HZlvuCCzmyPHNKw0T/hG3DF0nMz1z9/tB/LHNQLd0nkdlsY1V35yX
         Yhf9Vt3X3ddv+JemoAPlBPs0n6q4BIALysCnIlnQIUap8YugGp4xuqeQAo0VbUurEYM8
         Kz6YEyo/p9RMCg2Xb5/Qv2MB6Q7sjrxlyag3X9r3kskt+iorx4dJKexzMwmW/uoaoH5q
         /Fk0PrQ/mwx4qltmOYfsJ4RWEZ64hhm8EafTh9y2P8MsVwyS6aGNWY1buko1ITM7AMzk
         ffAljZicCswq6kk8dRGQIbeLsWFzr6WOPsHTeVgxGrFPgll1fjmiF8NOrBu9ljFR0otM
         ImCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797593739; x=1798198539;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wyqtdPdlkaZ7G2VJn/lOl6OrsYezHZilx+jqG1dieqI=;
        b=H5FOQTCOkNeKIQ/AsNtkFjvsotUDCOFTYxYinfyLJsN2FM3q8KlmwTGMTpXOmmuzTQ
         idlFKXE2eTlnWld4x5iWSGqzury6FUfA7Ffo++UM2EGSA3aJ7Ha1zTonIA3mcF/LpKvi
         VEkzMFMGVsMK2zPzW2owHY7B4FwOSfKPK+IUzSVvFC5WqZDyhpCIAnqyIyGM4QtFz6j6
         KWDBqGtxSVtK+XpTWFl5zry5FnRPIfFJvwhLLt7B10jZkLpga0DZIFAsiPq0dRmk/dJm
         fvTJ81hIlKg73ubyniAUxxEHiqisZYJ9gVNFcW3d6Ubr5195kPQasbWtl3mcHzcWc3Sy
         xSaw==
X-Forwarded-Encrypted: i=1; AL+hErF74RiokWtwdqQT4dcXQbvqGRz13csgvQaqzcFti5F7iPwdgOBVfhPrRiOqKPHVYgqudcpT0dSOl9+L+38=@vger.kernel.org
X-Gm-Message-State: AB4q+uEqX/7PDg+chQsTvdxipkfI//MkBz0ikwrr/kjf8qf2XZ1cQNL5
	ciMDkJBbYksM3FT2td2X+EU4hZ4VbIMZJJuIK9UGBc8g+jQi5+7CoNF/f4NlHk3esByMMJVAOnT
	wvIJgzUVdklNp15cjtoSmHT5Iw6or0xA0KxkYQu1mAUOiiDvLtEsR1ybvP3q8iL23Kg0=
X-Gm-Gg: AZFdTZcZ2theJnwGy6Qm3vRhW7YvcXx+9Q0c9KfwJBzw8Q09TwtgQP5hmxTMhxtQQ/H
	Q+HckePkujbjGwqT78H+ephTJNagJ/Ebs0cggG0r68GPOkwTxNan+MolBA/AQikf5r84k64L1Er
	UfSO/6+c4XWBx7QmqQrXW8yfNcRooX35nAeWSTDZZ2gf7hVJ+ooSCpnbCIxXKGlHFpbaElCpyk0
	/saX+BcIXVTu4VDNOwB5MZzSwvsz9+Bmku7QgMSAAMeG5iGr2ieTAwDZ+Cqz6fjnzHyUHfiTojW
	Pq8MzzcR86bKZGfdBHRXsCOMwyN2xsXG1A/CsneTlSe9wO4yASp5Nvrvdpf8fVj7LxbbeTm2xXN
	tMGxFKxT5q5fEV/p1KxpJ9Ezk+/2Ds/Ew73U0va7x3aYyo+ksXhjNw6YVklvrABrrgnewJfYR0M
	4vMLRYBnvL7RcvefPaPXhmvHubPr2HrG4qe6w=
X-Received: by 2002:a05:7300:545:b0:387:6059:8c31 with SMTP id 5a478bee46e88-38a725f65f8mr6463961eec.21.1797593739085;
        Fri, 18 Dec 2026 03:35:39 -0800 (PST)
X-Received: by 2002:a05:7300:545:b0:387:6059:8c31 with SMTP id 5a478bee46e88-38a725f65f8mr6463933eec.21.1797593738549;
        Fri, 18 Dec 2026 03:35:38 -0800 (PST)
Received: from hu-fenglinw-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a7cb3c919sm8231556eec.6.2026.12.18.03.35.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:35:38 -0800 (PST)
From: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 03:35:31 -0800
Subject: [PATCH v6 4/4] soc: qcom: pmic_glink_gio: Create RTC consumer once
 the service is up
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
Message-Id: <20261218-gio-framework-rtc-driver-2026-10-12-v6-4-b1cb790c2d66@oss.qualcomm.com>
References: <20261218-gio-framework-rtc-driver-2026-10-12-v6-0-b1cb790c2d66@oss.qualcomm.com>
In-Reply-To: <20261218-gio-framework-rtc-driver-2026-10-12-v6-0-b1cb790c2d66@oss.qualcomm.com>
To: linux-arm-msm@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: David Collins <david.collins@oss.qualcomm.com>,
        Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        linux-kernel@vger.kernel.org, linux-rtc@vger.kernel.org,
        Fenglin Wu <fenglin.wu@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-17187
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797593732; l=5967;
 i=fenglin.wu@oss.qualcomm.com; s=20260324; h=from:subject:message-id;
 bh=h8tYVA6RPJW0A6v+BpvB32o4K0q/hKPp6QVpvSDeqYU=;
 b=ulM4I9Iq9do741IFIn55oAGBXOcOaFeT/oozFRy5DU/7KmvwShD7mUzyuyX98V1Q+LzKq9ANo
 83bSbOUDBtVApps8/m8/hdeeNp91WDjSWq4HlPYbX2rQNeD7irK7Udb
X-Developer-Key: i=fenglin.wu@oss.qualcomm.com; a=ed25519;
 pk=hJdt3E7o54lql+miD2GaxwF74cDyhgNwMbmFOZ46bRU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NSBTYWx0ZWRfX3h4w8W4ZTdLY
 HWkmRztm727imq8thsz3GV0a2A1SsUV76AJJij8WPvnL5SWHmc+TzhnYxJfxJxjZMCBR9IkaSWq
 t0tnSg8MkzbZ2AIosOa9A0KiVZEPCaa7NZ1ChWT5ufIUEUyLO/ia6ymRjnk/gfsE3dr6UuRDsti
 Wf7lffziW6v0qafsG978uZuHukp5tm6JtWYK/fGT/5EWMw3ce6QzLqONh1SYWBUT4aFpI/jWoWB
 Lx43NOTN6ORlMT4knUHiHcUA/gv1DQBVq233wM4M7+q5dk8o+ScrOxC2eurPgqlrP+WV+iin6bz
 hkfrarxPhjb+W873+0dFTTuUOMOGHep0KoGmci6I/jMNEMbkpmDA+TtFYgr2PVZGtQImbLNaedz
 CkRX5SqaqImAM42IpEMoPR/qR/F0Ktdacu4gT9s800V/MTh+9aHHJHJGHqXd3MHqmzW1lJV/DEP
 xpCEZcfDQTE5fFJSuRQ==
X-Proofpoint-ORIG-GUID: 1LhNcMsofnNtw0L51sT4RUEr3Ygqpdlo
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b251a8c cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=sslTmYhAndsoWj1fHIYA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NSBTYWx0ZWRfX/+RPYndhXRgD
 LCjYz59jI5iK/JXMBojMC3u26p4K3KQpCMZ7yakNWz8StdGCv8Q5t8JHNDnbIMbk2OCaWd3hiua
 en9DLAl15fZQCO6GY06VS/71x45zLN8=
X-Proofpoint-GUID: 1LhNcMsofnNtw0L51sT4RUEr3Ygqpdlo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180045

The GIO RTC is exposed as the "pmic_gio.rtc" auxiliary consumer device
of the GIO framework device. Create it from the init work after the
PDR service comes up, so the transport is ready before the consumer
driver probes and accesses the GIO regmap.

Since the consumer creation may sleep and runs outside pgio->lock,
serialize it against pmic_glink_gio_remove() with a mutex that remove()
holds while setting @removing, and re-check @removing under it.
Otherwise the init work could pass its first check, let remove() bring
the GIO state down, and then still create and probe the consumer while
the parent is being removed and the transport is already down.

Signed-off-by: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
---
 drivers/soc/qcom/pmic_glink_gio.c | 76 +++++++++++++++++++++++++++++++++------
 1 file changed, 66 insertions(+), 10 deletions(-)

diff --git a/drivers/soc/qcom/pmic_glink_gio.c b/drivers/soc/qcom/pmic_glink_gio.c
index 7cbdc1f5c8c4..312f2242538a 100644
--- a/drivers/soc/qcom/pmic_glink_gio.c
+++ b/drivers/soc/qcom/pmic_glink_gio.c
@@ -11,6 +11,7 @@
 #include <linux/completion.h>
 #include <linux/device.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/regmap.h>
 #include <linux/slab.h>
 #include <linux/soc/qcom/pdr.h>
@@ -103,6 +104,7 @@ struct pmic_glink_gio {
 	struct completion ack;
 	atomic_t alert_pending;
 
+	struct mutex consumer_lock;	/* serializes consumer creation against removal */
 	spinlock_t lock;	/* protects the transaction state and flags */
 	bool pending;
 	u16 pending_opcode;
@@ -113,6 +115,8 @@ struct pmic_glink_gio {
 	bool service_up;
 
 	struct gio_write_req write_req;
+
+	struct auxiliary_device *rtc_aux;
 };
 
 /* Must be called with pgio->lock held. */
@@ -329,12 +333,61 @@ static void pmic_glink_gio_init_work(struct work_struct *work)
 {
 	struct pmic_glink_gio *pgio = container_of(work, struct pmic_glink_gio, init_work);
 
-	guard(spinlock_irqsave)(&pgio->lock);
+	scoped_guard(spinlock_irqsave, &pgio->lock) {
+		if (pgio->removing || !pgio->service_up)
+			return;
+
+		pmic_gio_set_state(pgio->gio, PMIC_GIO_STATE_UP);
+	}
+
+	/*
+	 * Create GIO consumers after PDR to ensure the transport
+	 * is up before consumers use the GIO regmap device. Hold
+	 * consumer_lock and re-check @removing, which remove() sets
+	 * under the same lock, so no consumer is created once the
+	 * transport has been torn down.
+	 *
+	 * Known limitations:
+	 *
+	 * - remove() takes consumer_lock before it sets @removing and aborts
+	 *   the pending transaction, so it waits for a consumer probe already
+	 *   in progress, and that probe cannot be aborted in the meantime. If
+	 *   the transport is removed without a PDR down notification while
+	 *   the probe has a GIO access outstanding, the firmware never
+	 *   answers and the access only fails after PMIC_GLINK_SEND_TIMEOUT,
+	 *   which delays remove() by the same amount (more if the probe makes
+	 *   several accesses). Nothing else is affected, the removal just
+	 *   stalls.
+	 *
+	 *   This could be avoided by setting @removing and aborting the
+	 *   transaction under pgio->lock before taking consumer_lock. That
+	 *   would, however, allow a consumer probe that already passed the
+	 *   @removing check to run while remove() marks the transport DOWN,
+	 *   so the consumer could be created with the transport down. The
+	 *   stall is accepted instead, as it needs remove() to race with the
+	 *   consumer creation, which is rare, and it is harmless, whereas
+	 *   creating a consumer after teardown has started is not.
+	 *
+	 * - A PDR down is not serialized against the consumer creation, as
+	 *   pdr_notify() runs in atomic context and cannot wait for a probe.
+	 *   This only matters when the service goes UP, which queues this
+	 *   work, and goes DOWN again before the consumer probe is done, for
+	 *   example when the remote processor crashes right after it came up.
+	 *   The consumer is then probed with the transport down and its
+	 *   initial GIO accesses fail with -ENETRESET (the pending one) or
+	 *   -ENOTCONN. The consumer is kept, as @rtc_aux is already set, and
+	 *   works once the service is back up. The race is considered rare
+	 *   enough to accept. Consumers must handle the transport going down
+	 *   at any time anyway, through the GIO state notifier.
+	 */
+	guard(mutex)(&pgio->consumer_lock);
 
-	if (pgio->removing || !pgio->service_up)
+	if (pgio->removing || pgio->rtc_aux)
 		return;
 
-	pmic_gio_set_state(pgio->gio, PMIC_GIO_STATE_UP);
+	pgio->rtc_aux = devm_pmic_gio_add_consumer(pgio->gio, "rtc");
+	if (!pgio->rtc_aux)
+		dev_err(pgio->dev, "failed to add RTC consumer\n");
 }
 
 static void pmic_glink_gio_alert_work(struct work_struct *work)
@@ -470,6 +523,7 @@ static int pmic_glink_gio_probe(struct auxiliary_device *adev,
 		return -ENOMEM;
 
 	pgio->dev = dev;
+	mutex_init(&pgio->consumer_lock);
 	spin_lock_init(&pgio->lock);
 	init_completion(&pgio->ack);
 	INIT_WORK(&pgio->init_work, pmic_glink_gio_init_work);
@@ -499,14 +553,16 @@ static void pmic_glink_gio_remove(struct auxiliary_device *adev)
 {
 	struct pmic_glink_gio *pgio = dev_get_drvdata(&adev->dev);
 
-	scoped_guard(spinlock_irqsave, &pgio->lock) {
-		pgio->removing = true;
-		pgio->service_up = false;
-		if (pgio->pending) {
-			pgio->ack_error = -ENODEV;
-			pmic_glink_gio_complete_transaction(pgio);
+	scoped_guard(mutex, &pgio->consumer_lock) {
+		scoped_guard(spinlock_irqsave, &pgio->lock) {
+			pgio->removing = true;
+			pgio->service_up = false;
+			if (pgio->pending) {
+				pgio->ack_error = -ENODEV;
+				pmic_glink_gio_complete_transaction(pgio);
+			}
+			pmic_gio_set_state(pgio->gio, PMIC_GIO_STATE_DOWN);
 		}
-		pmic_gio_set_state(pgio->gio, PMIC_GIO_STATE_DOWN);
 	}
 
 	cancel_work_sync(&pgio->init_work);

-- 
2.43.0

