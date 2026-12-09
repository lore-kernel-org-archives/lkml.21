Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796822749;
	b=YYmeF98Vj9P6Ad4HcZA7KRlgqe0WPdgIuCo66ylPnotx4297FiRqFbUuR6pxOBUaqC0P
	 V2vTUJ6Mk+nkERmZ6gaFRmxxYHzzkCbufMHAyPBmHV2BcNFkHK1DbfDq2TFZf1sx3rlQ1
	 HLM8PPZp+T5qkKLcJVzaeKVOc+X14jwrAF5HtOjvNnUfELkmyf3C8/8upW88arL2i1q/N
	 VHnR92qb54lF4pyBgP/Y0/5Doj5c4H7cFUltpkTAdVZ4FnrjG3zKYcfvuQlJG4ysWjsaM
	 j42u5aaFzq8Dd4dKu6KwaBvMpcZwDV/tn6EwkMb6N8mZqVULXfmQQepF5Sdm74rOyEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796822749;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=kIP7DEniR5Wjq9kCrROZzcsFI75UsQqtFu3RlMmPYew=;
	b=ynwnL10CjOcgcJ344RqP3a55iZpz08Y4Vh//1KtHRLG+5KurfJ6qtHffvjcjhnOr3QVj
	 pUEk/gRNydm4L1vGKoW2KgV8aQtvVxOPGPLW7gt9dTv+PAPUDOHU+vec0hQqSI096LwW6
	 0yq3KKCFnhKJM04g0yWZIXWcvAyNkMkO01s8DKgDlbHuo18NOVJQ5Szu6nvNhXVHG7Phd
	 nPwA2OQVfLCn9cNv6VKyDDBbyogz0uYXUlLB6L8osVx9Fslmpm5Se1X/mHJQDfwNU4Wdj
	 +A9FesjGAhNNwd/eqeceLBvVQBUencolY3LAh0CjdyEmqi0eQi9Kvv3cJ6DzzzPkRRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IqrRjzrP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kswtgyvh;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77B9C606A681
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 13:25:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77B9C606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IqrRjzrP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kswtgyvh
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASKrT423116
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 13:25:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=kIP7DEniR5W
	jq9kCrROZzcsFI75UsQqtFu3RlMmPYew=; b=IqrRjzrPHAoqggljv8EARyyaBoX
	J/sT0SebgHHrKJry+yRbbMuMOdux+dAUNbUfJon1JtUpzoKW0C1imjZOcB9DC50m
	gV5XJURFMzAbihG5YTTDaMHUV2IK8JxOEgchC5wwp0F+L/1HmSbYms1jPvJLPIo5
	QLhqX3ia+3M0Xt/ZpUVlD0e4mAwBryc6LXveP9C3StkT4mygKOCl2Khlvps1zlKl
	p0/Y6Tpjy3ybccv5WjA2EzHM4WMiGmtiJauecJ06X/p1PWZARECKZaN8rH+AqxJr
	FamFfhQ8bxSxMnnx48QOJaBj4ViLaeJhtSW3dzjL1KRtWTfqmioelnQDE2A==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqbv3v4x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 13:25:48 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55d2f5f1e1dso13023251cf.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 05:25:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796822748; x=1797427548; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kIP7DEniR5Wjq9kCrROZzcsFI75UsQqtFu3RlMmPYew=;
        b=kswtgyvhbeF3YvAAgVuDMHuAhyn/m0nAYO5aVLMqe6X7Zpkm7F1wHvR1efnPss6+cq
         23rqv5Lrrc2MdcWB5VwKfTKPKfuCNJ99OcmrKpaKy/iCEzQNEF/o0hHMs6oW8cHdRH2U
         ipVvdatPro04nmnR9qpYY1nXoA+DSaH3NOC5kHoctTapdk3js2dAUNbB+U0FtNqMHfOw
         hnhPdGoSrwYA+NabXny4/FCDcJ7mP4HVEE0S1o85iwNh/wWEbVnk3+sUkv9bIGfgoAh6
         21C0+NbT2/zpVqoNCAqilwuB+/3AMvSQB3JClkxdZ7kCSx+5xc0K0D3IvmL+RSI8JBjX
         +vSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796822748; x=1797427548;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kIP7DEniR5Wjq9kCrROZzcsFI75UsQqtFu3RlMmPYew=;
        b=S/jmWnslYbZ3+FUQdcvLgdOdV6yGyUUyjFEOuZ5GkUaY57W1KxWlUZ7iz9HcVHjEef
         hoI7FRgI4qSPRagfKGnx7gR4Kt8bmaPYtLPM2CvJ1lj7ynaYqJm+LAyiwFe2h/Qq9eSe
         etW+heHwfKNZLfztRr3tMs0+Ia2gQu5TAxq1E4Ik8lAQltpeo0fHTKLp+B1RguS4PISJ
         ZikM6d1crUUnE+jjMUdVsvi1PiiLrnT40Rg8hgdoo7v09oqMgE5Eu6kbtZgDEAvI+RCq
         v4OJrvs9YlCHeqzyPIQXd5CMOKIQtpFTK5xxnKkofLpfUlGTctTUivJGageY0kWTXbbp
         TxfQ==
X-Forwarded-Encrypted: i=1; AL+hErGn1/94mAjBbbtjvTNf6u+dL2/aVPDM0WicMnhc4fr0m4TmXHnDmqXbss8aWYRsHdRYLf9yLND2X1SN+iQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9RZG3c7mqkKUjZ86GfNgOyz1DuVPEEsUVxOYqArFlev8cK6aFn
	kcPVrOeBXAHZh97vs3CckWpfXpqfZeCTAvVib7nhgPpP6JIqMi4vhj2SN+H7lc2bWygG9/0Dja2
	tPMMXIatQFYsTe5lx/+dQaemYugIcL3n9Df+bKXBLXYSAFs3taaNpvaqRwuBwhDoWVQo=
X-Gm-Gg: AZFdTZcdQx5902n48Z35muTT0pS2RTE8F8aoJPQZrf5MxAoDHcXTlBI2pT4yDfA44+I
	Yh3kHQaEIHr54VBrxysDlYdtTtX4p+9ffGnOLPbyInG67HeCE8sJcRWGaK7wEu2l9o3Uz0djL80
	hhm5Jhpl8h9AfMsKk6ihUeRWYaI7dYzxLuyJThfw1xPAZoo5xfohPx9amR1E3FWJdanDgUZ3nYF
	CjMlGhFvk9UUaBCiGeltxa5ZZJltcM4d/PbB78+rlGklxt6KXAJsUXuSkSMWMPnRPoX2Z8rR+nB
	5iq4uv03jC5ti2a1Bqc4shfQwQsrBvdmqKg/NMCoXRol20KOT6fyygNBLF8RR1uIYgWixND29hC
	s25r/H78FJz7d4t3PKwNyBAv6dKPQD89gAJN7D3glp+VTNq3/6un0OP+5o/I8bkYX5O2iGMj2TM
	sYLZX7XYbCEZuOmN7PT2BR7rEuwyO37R0=
X-Received: by 2002:a05:622a:2597:b0:55b:d0f1:1dd3 with SMTP id d75a77b69052e-55e7daa5d5dmr31134021cf.76.1796822747533;
        Wed, 09 Dec 2026 05:25:47 -0800 (PST)
X-Received: by 2002:a05:622a:2597:b0:55b:d0f1:1dd3 with SMTP id d75a77b69052e-55e7daa5d5dmr31133611cf.76.1796822747004;
        Wed, 09 Dec 2026 05:25:47 -0800 (PST)
Received: from uffe-tuxpro14.. (h-178-174-189-39.A498.priv.bahnhof.se. [178.174.189.39])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be66630454sm678873a12.7.2026.12.09.05.25.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:25:46 -0800 (PST)
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
To: Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>,
        "Rafael J . Wysocki" <rafael@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        driver-core@lists.linux.dev
Cc: Geert Uytterhoeven <geert@kernel.org>, Brian Masney <bmasney@redhat.com>,
        Ulf Hansson <ulf.hansson@oss.qualcomm.com>, linux-pm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
Subject: [PATCH 2/2] driver core: Fix use-after-free for devs in the deferred_sync list
Date: Wed,  9 Dec 2026 14:25:25 +0100
Message-ID: <20261209132530.168320-3-ulf.hansson@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209132530.168320-1-ulf.hansson@oss.qualcomm.com>
References: <20261209132530.168320-1-ulf.hansson@oss.qualcomm.com>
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
X-Proofpoint-GUID: qIwAOGRmItagldNv48uZKCdtKC1evIHK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1MCBTYWx0ZWRfX8lZqhyFoGatg
 5y2FUxb8I8lQXnnk0Ns8ldUAE7oc0gj6ngw8e8HV0V94lSMmxwZEdCveROa+xgmczwqSk6mo8ET
 j378s811nycBI5lgB16ZSQsM5EuGV1emSb09dLFyduZqZdos9/gf+7e3TmpmfoaCZeWz7Gyhzqv
 4DSgQwqUEfyH/eiPWI0Gpe76/HxhjjUKb1yzwE3F2WM7b/eNXAUwhwoCUGpKbr7sK94hBcqvvrC
 gdQZYaNstnKinw1FofNozWjS1BCgjdShMp4Jq2zZsudhgaY0nM4iku2/tMe9ZhK4eMB5aggdSho
 k+LdJrl1eC6Jf1f9YO+NHdqzZ+qRNF3vrHTFYS0G08SuuiPIxlfhgkyP8sqc7UKh5K7AhnveJNr
 5xgsk6uOnidz+mfTUog3QUnC27ZfmjIYdkWMqF317kMGayrIx312pElVwgjf74qp25jYp9IC4wR
 4bTudqC+jy9CqIzvdlw==
X-Authority-Analysis: v=2.4 cv=G/CJgNk5 c=1 sm=1 tr=0 ts=6b1956dc cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=h7aNHqOhPKB91FvYUefsSA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=NmvYfOb7eQr4MIvXuioA:9 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: qIwAOGRmItagldNv48uZKCdtKC1evIHK
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1MCBTYWx0ZWRfXw6d9plU4Xd93
 w4D5io6BzLzTa7o154fNrkXnqIpFuOP2SlQSpG9BP464CapsnsZXr+Rj+8iNQCKOP/3fh2th5sG
 Asvry+OoZ3Jx5AQzr4MLL1sKLvZmY/w=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 lowpriorityscore=0 bulkscore=0 phishscore=0 suspectscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090050

When sync_state is temporarily paused, a supplier device may be put on the
deferred_sync list to be handled later on when sync_state is resumed.
Before that happens the device could be removed and released, which would
leave a dangling pointer on the list and lead to a use-after-free.

Fix this by removing the device from the deferred_sync list in
device_links_purge(), which is before the device can be released.

Fixes: fc5a251d0fd7 ("driver core: Add sync_state driver/bus callback")
Cc: stable@vger.kernel.org
Suggested-by: Saravana Kannan <saravanak@kernel.org>
Signed-off-by: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
---
 drivers/base/core.c | 27 +++++++++++++++------------
 1 file changed, 15 insertions(+), 12 deletions(-)

diff --git a/drivers/base/core.c b/drivers/base/core.c
index ff64fa20b693..b8ab198accba 100644
--- a/drivers/base/core.c
+++ b/drivers/base/core.c
@@ -1304,6 +1304,18 @@ static void __device_links_supplier_defer_sync(struct device *sup)
 		list_add_tail(&sup->links.defer_sync, &deferred_sync);
 }
 
+static void device_links_remove_deferred_sync(struct device *dev)
+{
+	struct device *pos;
+
+	list_for_each_entry(pos, &deferred_sync, links.defer_sync) {
+		if (pos == dev) {
+			list_del_init(&dev->links.defer_sync);
+			break;
+		}
+	}
+}
+
 static void device_link_drop_managed(struct device_link *link)
 {
 	link->flags &= ~DL_FLAG_MANAGED;
@@ -1565,7 +1577,6 @@ void device_links_no_driver(struct device *dev)
 void device_links_driver_cleanup(struct device *dev)
 {
 	struct device_link *link, *ln;
-	struct device *pos;
 
 	device_links_write_lock();
 
@@ -1588,17 +1599,7 @@ void device_links_driver_cleanup(struct device *dev)
 		WRITE_ONCE(link->status, DL_STATE_DORMANT);
 	}
 
-	/*
-	 * If the device is on a transient sync_list leave it there to be
-	 * processed later on, but delete it from the deferred_sync list.
-	 */
-	list_for_each_entry(pos, &deferred_sync, links.defer_sync) {
-		if (pos == dev) {
-			list_del_init(&dev->links.defer_sync);
-			break;
-		}
-	}
-
+	device_links_remove_deferred_sync(dev);
 	__device_links_no_driver(dev);
 
 	device_links_write_unlock();
@@ -1714,6 +1715,8 @@ static void device_links_purge(struct device *dev)
 	 */
 	device_links_write_lock();
 
+	device_links_remove_deferred_sync(dev);
+
 	list_for_each_entry_safe_reverse(link, ln, &dev->links.suppliers, c_node) {
 		WARN_ON(link->status == DL_STATE_ACTIVE);
 		__device_link_del(&link->kref);
-- 
2.43.0

