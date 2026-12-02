Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207347;
	b=zleVH93OKAFnyzdtH7a6/Yd8AQhBlgYpA48e1rfWXmFthk97y7DnQHbYJ7kk2jxL1r2v
	 nR5piiQX0wE+ZU5rCnI1pPmFO3olhPwYqtq9pDAwYEKF1+gZt5btOx0S+IzxVO4xT9t+U
	 FSb67ZWMM9fgDc2sb+io4wIJ8n2MuRKbonKEWk690SC9UpQfJg6jf584axDWv0Ms9lv2R
	 EA9UcJPtcabDCzDLcKekuPGUrV3s98UMIlYY4NUT53FITMbWcaI03ja+PjSbjs2T7Exvx
	 +MBxmv8I0RQsuHRa9+qNDpPwrtKlEJ/s1OnzQUeA9aCBODo+7e05SLzXeJlP42fjFFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207347;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=NkrzmEkAHq20EuRRUrKrlZyfF4WbhgXictoe8bLCbvg=;
	b=HO1luylm0b4KpDzCiPHy+5P3NQCxMPPI1sgRu7bhRBa0mJJOlj0GqTbKB5x7N3AtLW/W
	 /frHvsw9JsplGQtrD9k/ht4Pbe39BtJn2Bnj7zZOlaFFRWm5iUVwwBFhZb+Gsie9sd7W+
	 83ygz8HoKVayhaJg1EsK/wfEagMjwaGTyj08rfhlL4n9oY5uecPJHv9ghRDZlei9sHv4P
	 7HIRmsmq8j0kodLm/1a+JMZX5syUIXnhoYleRio7RrO5Gddd+XXN83kyLEJwBmj5bUtXV
	 RligBwbFefjm+DO+tB3Tf7uWsxphMskYngMo004Zm/fycPoLJaz2zCaj5yJ4JRYiCrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IIOoIqW2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QrcaNBVz;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DF2E606A329
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:29:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DF2E606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IIOoIqW2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QrcaNBVz
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26oxqF267766
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 10:29:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NkrzmEkAHq20EuRRUrKrlZyfF4WbhgXictoe8bLCbvg=; b=IIOoIqW2q509Zyo/
	Go09oena2GteWanrI/sPlKOVo5BKXac+zjw9lJcZEDCAbAV8zTIm6AWGCzMx/l3T
	PqQlQZWJgajfZhgMPyeEeqRojLLcnWjsRjraN2HJveQaUQR0r+vPQW+qQ7p+agaU
	x5+zUZykwGauaxZMHnMVwf4gnWAlfngdbETSdnBoSJxNieKqdwpml0MPEW9OAzVw
	2I/XRbBRK7/ftn2iAhx9FYIUtVkaI5ieGzXwosX9Q4wAWYnu//Ywvxwe6TilpOLQ
	Lc3bawcRKBXUWXBWr+gWPGvWWIz07ApnqTFUuefy5opIDokIb3nMpHN9GHgs4uDw
	sj0kbw==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja3ax3guu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 10:29:05 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cddc4bde4adso7600441a12.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:29:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796207345; x=1796812145; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NkrzmEkAHq20EuRRUrKrlZyfF4WbhgXictoe8bLCbvg=;
        b=QrcaNBVza5Ve/YMgNchbHdJ61BTqdL2J1a4/jGEw4WMT/IZlECqf9VpvESR6CcZ9Kn
         /KiGk+l01aILDXbjexJGzb2sg1GHNk/IBhEzaQZTrwz06AZPYcK2C0LIFIviLLqhPRu8
         N+3JsbWR66+GABA9wpKyKq5yN2+i72UkdQlEb8fS9PwTQoqNlXyOWsyour93FMZGLNte
         2jtbrbRHOumlJzfnvZKJxFiVR9gn6Y1lWX19j1GhqbSUVUCXtRu5UjWJfNZYmBRVgdhC
         ygcBJY5zQeemijPRSd30YhplfiaXnazYe8E2WhkKkAfeqzcFZBkJDBYRuAZUT1xOF1Ri
         98gA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207345; x=1796812145;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NkrzmEkAHq20EuRRUrKrlZyfF4WbhgXictoe8bLCbvg=;
        b=1y4zTubVt/Z5PSDb0pT71OLxe6tLeQSd7sJT/CE5+fsQXdfesVrC/vPJf92OOrwcW3
         I6u1LP5zOufO504E6sK+QZmcxvLPcWbh0IKatc1DxD8CG9fS+18gZ6ezKO08ofUXIm5v
         0fURkOg5OFz2DiYbQBPS8fZrlc58usd1Z8aeVzSdAvI9bK5aWv6Cfz4Tl/Tx3IMshvuT
         2e3FesGpKukfFUyWidti6DiZjelsZLdK+nY13jJFL/J9Y3+VAbDk6C9fsB2l8R0xZV47
         iTKVBvJgnVTa2FojPwqBoA0wgzpSt6AnLFwNdbXjTJZeZRtp3gK9k2GU+utbTr7OELWY
         5dTA==
X-Forwarded-Encrypted: i=1; AL+hErGARrCjwtEgfqQRjdrmxysXAljo+NrtXQKikY99kJEsgQBbOiycEmFvfnkz++GGksXFuGdRLVRdJwkmC4o=@vger.kernel.org
X-Gm-Message-State: APuU4Z+xruTlON9bPfVyHfuh1r7+I1u65PCYYphHk0+vXuqV/K7/LQVY
	eRPLrTXrbHQ6Ebwe8pbG9OgyD+RQ82s4iO4PRNvj7yCsPvKrVIxN6y0xvhKPPrgKMSylAaXCiuF
	617FMqXJYbnT6YrKMl9zUWkcwxYMR3s0q0MIS8MvzCh45AIDVFB7cgRv+Ns7IAhLWgOvWkrTDTQ
	==
X-Gm-Gg: AZFdTZf0gBbvHtMVTi6oXjkoiTYW2liq5G0Ksq12hO27qb4XyxI+rVX/5RkddElCknI
	xC0QD84h5BcWPMzA4Nxelu6v/tQu29WgPnc2q9kmnhG1Cp1JPooAI4FjEOQeAYqvFMpaPqLt5iD
	6pv5nwSWJOJQmq0J7PHONVPsQf2jm/tMbqHcAD1fMKzLEi+x/pwCsEJjIMpP+r3NB2b3J/a5sdt
	gDWSBQ0YWf2iXjjKWCNBL49pEB8+HtZriFzrTBCX8eC2QGGJilMw5PkO3IhLsus4I0nSWi8K2GD
	530iaf1oqTPD8SZQjXHhJsKTDWJXyM/PT1MwAXffmNRrYjK2dwdKm65E0BtjcKqN8kMBKiVLnRq
	Okn8kpZww49O8KB682Wr6KYwK61ue34fg1Xq+98E0VX6ZSjiR5iDP7kY3DfFhZEsHmNd7o/TekG
	qeSZQWIomSB39NKndF9nTjPNAMnjU+TTFBRilCo7WohmRT48Lu85JxR1sIRsS1nCEollaaor4=
X-Received: by 2002:a05:6a21:918f:b0:3e1:bb25:126b with SMTP id adf61e73a8af0-4014db580b0mr52528420637.36.1796207345147;
        Wed, 02 Dec 2026 02:29:05 -0800 (PST)
X-Received: by 2002:a05:6a21:918f:b0:3e1:bb25:126b with SMTP id adf61e73a8af0-4014db580b0mr52528386637.36.1796207344641;
        Wed, 02 Dec 2026 02:29:04 -0800 (PST)
Received: from hu-pooventh-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6d026d6fsm21699027a12.19.2026.12.02.02.29.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:29:04 -0800 (PST)
From: Pooventhiran G <pooventhiran.g@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 15:58:09 +0530
Subject: [PATCH wireless-next v5 14/19] wifi: mac80211: filter uplink and
 downlink frames based on ST states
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
Message-Id: <20261202-smd-v5-14-1b020be65c7c@oss.qualcomm.com>
References: <20261202-smd-v5-0-1b020be65c7c@oss.qualcomm.com>
In-Reply-To: <20261202-smd-v5-0-1b020be65c7c@oss.qualcomm.com>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org,
        pooventhiran.g@oss.qualcomm.com
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0MSBTYWx0ZWRfX//j8bmuazbUk
 QqQRq7HWlMVlmVUOPvKqMqbUX6jscxG+hr6dQL5TaPpDtZcMCrr0tU+XbKFAh2JiefNvyCPA7ha
 ZE8VO+b95iN2AJPkOTk7c7i3cawfTao=
X-Authority-Analysis: v=2.4 cv=J5s/fwnS c=1 sm=1 tr=0 ts=6b0ff2f1 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=t7-iOsA2CWLgBYMPSPwA:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-GUID: diyb1lL43Ab6rAzk1eI5bA5FOXtbH6dN
X-Proofpoint-ORIG-GUID: diyb1lL43Ab6rAzk1eI5bA5FOXtbH6dN
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0MSBTYWx0ZWRfXzulP74nZrozs
 T+lfAdl0U3jSkOvgETz/SO3sipNbtGZ27bzgxTUQVZkckeh8csZofSH72Yo6o3jUJYvzmqYRclw
 5TS5mWPDkHs80BmeES8nwt5qjOt9Ygx5EAs5OSm2BLE9doqA3gEqPd+dQkRj+4opG0LDrT6meFu
 9lQUyWutWT8Fm9AMoa2e6iDOjmbP7O/XldV7KFsm2rhx5JESbivwOAMuALC/qEybFkyDeno2xNX
 hfQHHtx0cUMziy+pADrYsLxhSvB+E1UrxBXaSb7/sY4wbsdxHYghLdk2F5vFLzRL9Qax08EXfxV
 /sLiQCcfAgulef2DJfnvsbe+SKI+VJ1KUINuYMmN9cAl/Htys9v0jYCq0msZrjyG897vk/yPvcH
 jCnGz87Ve6EQjBFFVP6P4mwHCqjZVjRXn8RD1xvpLjMfSo6PccTnizhf8JF0x52POiDz9mGHA5a
 wMNP0TiJEon7vxmxzdQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 phishscore=0 spamscore=0 clxscore=1015 bulkscore=0
 malwarescore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020041

During ST, based on the state that the non-AP MLD is currently in, there
are frame filtering conditions imposed in both uplink and downlink
directions, as per IEEE P802.11bn/D2.0, Aug 2026, subclause 11.3.1.

State 4a:
 - UL/DL: All Class 3 frames except ST Execution Request and Response
   frames are disallowed.

State 4b:
 - UL: Class 3 data frames are disallowed.
 - DL: All Class 3 data, control, management frames are disallowed.

State 4c:
 - UL: All Class 3 frames except QoS Null, Control, and UHR
   Reconfiguration Notify frames are disallowed.
 - DL: All Class 3 frames except Data, Control, and UHR
   Reconfiguration Notify frames are disallowed.

Add the filters in both tx and rx handlers to implement the conditions
to avoid exchanging those frames while the station is transitioning
'seamlessly' (state-4) to the target AP MLD. The unexpected frames will
cause out-of-state operations and leaks in the context transferred.

Signed-off-by: Pooventhiran G <pooventhiran.g@oss.qualcomm.com>
---
 net/mac80211/drop.h |  1 +
 net/mac80211/rx.c   | 45 +++++++++++++++++++++++++++++++++++++++++++++
 net/mac80211/tx.c   | 43 +++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 89 insertions(+)

diff --git a/net/mac80211/drop.h b/net/mac80211/drop.h
index f433ee17cce5..fe037c94b2ca 100644
--- a/net/mac80211/drop.h
+++ b/net/mac80211/drop.h
@@ -109,6 +109,7 @@ typedef unsigned int __bitwise ieee80211_rx_result;
 	R(RX_DROP_U_UNHANDLED_MGMT_STYPE)	\
 	R(RX_DROP_U_NO_LINK)			\
 	R(RX_DROP_U_DEFRAG_OVERFLOW)		\
+	R(RX_DROP_U_SMD_FILTERED)		\
 /* this line for the trailing \ - add before this */
 
 /* having two enums allows for checking ieee80211_rx_result use with sparse */
diff --git a/net/mac80211/rx.c b/net/mac80211/rx.c
index a2356cd17691..a152471151a9 100644
--- a/net/mac80211/rx.c
+++ b/net/mac80211/rx.c
@@ -1628,6 +1628,50 @@ ieee80211_rx_h_check(struct ieee80211_rx_data *rx)
 	return RX_CONTINUE;
 }
 
+static ieee80211_rx_result debug_noinline
+ieee80211_rx_h_st_state(struct ieee80211_rx_data *rx)
+{
+	struct ieee80211_hdr *hdr = (struct ieee80211_hdr *)rx->skb->data;
+	__le16 fc = hdr->frame_control;
+
+	if (!rx->sta ||
+	    (rx->sdata->vif.type != NL80211_IFTYPE_AP &&
+	     rx->sdata->vif.type != NL80211_IFTYPE_AP_VLAN) ||
+	    !rx->sta->sta.smd_sta ||
+	    !test_sta_flag(rx->sta, WLAN_STA_ASSOC) ||
+	    is_multicast_ether_addr(hdr->addr1))
+		return RX_CONTINUE;
+
+	switch (rx->sta->st_state) {
+	case IEEE80211_STA_ST_NONE:
+		break;
+	case IEEE80211_STA_ST_PREPARED:
+		/* 4a: Class 3 disallowed except ST Execution Request */
+		if (ieee80211_is_st_exec_req(rx->skb))
+			break;
+		if (ieee80211_is_class3(rx->skb))
+			return RX_DROP_U_SMD_FILTERED;
+		break;
+	case IEEE80211_STA_ST_EXECUTING:
+		/* 4b: Class 3 Data frames disallowed */
+		if (ieee80211_is_data(fc))
+			return RX_DROP_U_SMD_FILTERED;
+		break;
+	case IEEE80211_STA_ST_DL_DRAIN:
+		/*
+		 * 4c: Class 3 frames disallowed except QoS Null, Control, and
+		 * UHR Reconfiguration Notify frames.
+		 */
+		if (ieee80211_is_qos_nullfunc(fc) || ieee80211_is_ctl(fc) ||
+		    ieee80211_is_uhr_link_reconf_notify(rx->skb))
+			break;
+		if (ieee80211_is_class3(rx->skb))
+			return RX_DROP_U_SMD_FILTERED;
+		break;
+	}
+
+	return RX_CONTINUE;
+}
 
 static ieee80211_rx_result debug_noinline
 ieee80211_rx_h_check_more_data(struct ieee80211_rx_data *rx)
@@ -4305,6 +4349,7 @@ static void ieee80211_invoke_rx_handlers(struct ieee80211_rx_data *rx)
 
 	CALL_RXH(ieee80211_rx_h_check_dup);
 	CALL_RXH(ieee80211_rx_h_check);
+	CALL_RXH(ieee80211_rx_h_st_state);
 
 	ieee80211_rx_reorder_ampdu(rx, &reorder_release);
 
diff --git a/net/mac80211/tx.c b/net/mac80211/tx.c
index cb9ecac25a9c..aab0f8f6bd9c 100644
--- a/net/mac80211/tx.c
+++ b/net/mac80211/tx.c
@@ -308,6 +308,48 @@ ieee80211_tx_h_check_assoc(struct ieee80211_tx_data *tx)
 	return TX_CONTINUE;
 }
 
+static ieee80211_tx_result debug_noinline
+ieee80211_tx_h_st_state(struct ieee80211_tx_data *tx)
+{
+	struct ieee80211_hdr *hdr = (struct ieee80211_hdr *)tx->skb->data;
+	__le16 fc = hdr->frame_control;
+
+	if (!tx->sta ||
+	    (tx->sdata->vif.type != NL80211_IFTYPE_AP &&
+	     tx->sdata->vif.type != NL80211_IFTYPE_AP_VLAN) ||
+	    !tx->sta->sta.smd_sta ||
+	    !test_sta_flag(tx->sta, WLAN_STA_ASSOC) ||
+	    !(tx->flags & IEEE80211_TX_UNICAST))
+		return TX_CONTINUE;
+
+	switch (tx->sta->st_state) {
+	case IEEE80211_STA_ST_NONE:
+		break;
+	case IEEE80211_STA_ST_PREPARED:
+		/* 4a: Class 3 disallowed except ST Execution Response */
+		if (ieee80211_is_st_exec_resp(tx->skb))
+			break;
+		if (ieee80211_is_class3(tx->skb))
+			return TX_DROP;
+		break;
+	case IEEE80211_STA_ST_EXECUTING:
+		/* 4b: no restriction */
+		break;
+	case IEEE80211_STA_ST_DL_DRAIN:
+		/* 4c: Class 3 disallowed except Data, Control,
+		 * UHR Reconfiguration Notify
+		 */
+		if (ieee80211_is_ctl(fc) || ieee80211_is_data(fc) ||
+		    ieee80211_is_uhr_link_reconf_notify(tx->skb))
+			break;
+		if (ieee80211_is_class3(tx->skb))
+			return TX_DROP;
+		break;
+	}
+
+	return TX_CONTINUE;
+}
+
 /* This function is called whenever the AP is about to exceed the maximum limit
  * of buffered frames for power saving STAs. This situation should not really
  * happen often during normal operation, so dropping the oldest buffered packet
@@ -1883,6 +1925,7 @@ static int invoke_tx_handlers_early(struct ieee80211_tx_data *tx)
 
 	CALL_TXH(ieee80211_tx_h_dynamic_ps);
 	CALL_TXH(ieee80211_tx_h_check_assoc);
+	CALL_TXH(ieee80211_tx_h_st_state);
 	CALL_TXH(ieee80211_tx_h_ps_buf);
 	CALL_TXH(ieee80211_tx_h_check_control_port_protocol);
 	CALL_TXH(ieee80211_tx_h_select_key);

-- 
2.34.1

