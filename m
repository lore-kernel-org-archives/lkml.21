Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797398366;
	b=Q0ZETt/uitINMDCr5hjWwc/CNES5HgCu1sWRCha2NvBT5HHjAcOo0q05ClWqf+g19hcj
	 U0S9ZyVyGqXBQHj2Z9Mssyav3lPfNrjKrzlmGE0fQTtMHEQFfXtM1zLsxkruP0aDZCJjG
	 ar9cJ9eW8NJlQBRFwH+BXb4JR65t22BpYXnU41ss+HMrhk3YULHsiwgUug3FI/muq6e3x
	 tPbufamn5FI3CnW+g4O7+9GomcmwN+U0SWsQG9elRoJyHQdpVTyqAk+iOn/DtT6iSDl6R
	 jRC5UTZiW/2Ejet/mD3KTfmxhQb0aovDoNfMOnV61QVuy4VAM1oc485lTZqsvKW0bhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797398366;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=spFfPIU3dG7bk3GhBK5jPsIk1zlo2Sk7J9PlZkE1g6k=;
	b=nDac4t8Qdau6ZeAz/YXQ0Dz6pFo+qJ8TmA4r8Pe2H0w4Zh6bEi+gOfycqNZW2bk4rY5t
	 rDOa5BIcuWy6GyGKMNtCTg6WWjao7r0cgnUkBY87wink5UtWjF2qL2qeIpZ6toi++JWV+
	 yz6uUYcPDMjfwf387QmxTLzKZkuDGz7lOgvE0nORdMxTGED5xMTK3cGrMLJivFrPo22+1
	 MUPGchniv0y3/+Ec+BEGO3ZJQLlfqnX4y3mPXAY7UHHiQfuvk/7VjItx/SMnc6xWY5WYM
	 uejw9+WCaExsFvK9eEPvsASOKmDKqfYknErd/r/8KlHl2KLVuO4F2Kej9lT9mRwm/yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OVBoBZvX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CeyhYZ1j;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBF11606A321
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:19:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBF11606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OVBoBZvX;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CeyhYZ1j
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG3KneJ3169477
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:19:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=spFfPIU3dG7bk3GhBK5jPs
	Ik1zlo2Sk7J9PlZkE1g6k=; b=OVBoBZvXk3bgS405J+17OwvJ/E0oCZ4htvMznr
	SsKmJ56H0QNvyxEZwMsKnR30MjGYx0dQ+pl/fEYKR8wcEXA5mWn9e6paJx2HPK2Y
	fWzUGNUXpR+RMApvk265RdLgPKFQY9wylJjBUJdQdb+cgVsdRNB/75Qs7TG44dNM
	rZVcEE1FiSjP2helqCgpt2yscsJ0DXCgIqgUuqq+os131IOS1ywZVmR9eyhTNjHZ
	m2q/XJUQFCX1Dv/WRXfb5HtbYHhDLshfofPsSHyrBNwJdqoPTlzjrrEOnnsg9SX3
	SOnxG+dzlmKbwemE+UB4SP/GTpNpHpw3pEoIxxu5yoUrzSMw==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkb1f22pp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:19:24 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b42c3dba96so2074885a91.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:19:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797398364; x=1798003164; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=spFfPIU3dG7bk3GhBK5jPsIk1zlo2Sk7J9PlZkE1g6k=;
        b=CeyhYZ1jKyRLy1TfEyojr2bSu4zgxI0NhKLj3Z84XuLIfTOwmeWvXVgQoHhH7pY5cE
         DyPkOZW2N+e9hV20f1KW5Ha2UPvVbKelM7vcl+pGdbEcKCMYlj+q2AUnH3Nj5gzQcI/B
         Ii3HlCoNzxzFmMjrSfjjXqe7SpIwiJ6cFIMMLZe3mfpefXFaCHR377Tyc8nUajhXvfBd
         hEnyR0DH+fi/5beZns0pr6cA80aTAyNcpSoxgk018H4P39Ptl23BYrGr8Uxxng05M9k+
         vo5hMscp4pE0Wd8SRONXBk/KsRXT5FpYJQ5BzuZhEm2zyZ5AIEZ+M4Bsu5Uu1tY9Srg9
         WCVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797398364; x=1798003164;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=spFfPIU3dG7bk3GhBK5jPsIk1zlo2Sk7J9PlZkE1g6k=;
        b=t2pW7YrwL7hut6m7NpJXHpT+MZFBxC0G9cVEkaZ/hvXXSBSv8E/Qpl29wxam7+h2qv
         dvgIeGgluwpcYnBOVNNM+N0YpOoJ4oMhotNcnnw5L8FoRVHkFYEF2rvidwT1mwtbdIy0
         xaojUynF/KmRagTCuw4On+c7fq7IkiPHzYUzae4h0j+rX4TYs4yNzUMhJlQEdS3JgX5H
         95C2Wz78ZDVdachVV4Zy9Fjj4qID3ds1UCcSSMzwwnxurekVquAWYRMxmf4y4wbHP9Oo
         FflxJ9AQBUwY9h6lw/bY1/Rko84+JE3quRDpoYJ0zxJDwPzHhxXsMLeSB9/awOW6gvW8
         oUDQ==
X-Forwarded-Encrypted: i=1; AL+hErG9qdVkdcxMkAwU/T6VsFnWHndbeN4al7kqgy0qgV5LoW4GjU4+xKRTC6TszNPQzP1lIotHTCTa6BDZFuM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHk0ifndhCSSOEUrVyvsh6oeAsPOknyfybn0mF/VFDfpzQc/rV7
	ELkA0bq2aXFDnxrrpznFe1BqpXw498g+idCAdS94aWkw8MzvNjUdQZYG7fzTAYH5i29Y1eAD5Vn
	K57eKz+3wogT3cCVExJydmehtJdBqvYprM8oQm7VfYvgSna7GmsHycPU1Tc+WJXRBL6w=
X-Gm-Gg: AZFdTZdsmkNKVBT4nMjpZe9xBrqIkLH008ZmJNT/+1HgE7ioiyYL3RPtDzIygFZdRie
	ZCOcTwmkkVO6Y0QYwVkqT3dKZtEBnFjj65M4TEPfPYaV7i5BDAIUseRUlgQrvJQgVe/6JltMJfp
	xGYW0tcs/ypEod/NlRvmZKtY0BMWhPVlCagz0Cg6ngGwIkWHtpRE21hBCnCQXQ3cu4S1soKN6+t
	lnWTjeB9xI6Pa5dafsiiI+AqABTSugSQZY63ll1x9vOGJqLv4j2uzWU8PT76qd3lfAv3s2CJ/ms
	ZN+ZqHiNb+IxFIooFnC7v2hGWetKs2Tyme393Z3AgIDh+Rb7akN0FKfatIQq0C3xZF0OUTYrzsG
	PobrNcQbQeRa2EoRd65YsCy8ZaSQakQUnL7Kb+ycIzXSKOVB7cX8lqc8a6qgJ0E/h1dmhqSHQJk
	hzt/mprONdDU5zrv2FCBExF8k6JnZXjH8FKUVbCvYMH0aVyac9Sw==
X-Received: by 2002:a17:90b:5906:b0:3b5:8f72:e47d with SMTP id 98e67ed59e1d1-3b94c9d595dmr871626a91.48.1797398363673;
        Tue, 15 Dec 2026 21:19:23 -0800 (PST)
X-Received: by 2002:a17:90b:5906:b0:3b5:8f72:e47d with SMTP id 98e67ed59e1d1-3b94c9d595dmr871591a91.48.1797398362878;
        Tue, 15 Dec 2026 21:19:22 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b9a35csm6998323a91.0.2026.12.15.21.19.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:19:22 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Subject: [PATCH v26 0/8] coresight: ctcu: Enable byte-cntr function for TMC
 ETR
Date: Wed, 16 Dec 2026 13:18:50 +0800
Message-Id: <20261216-enable-byte-cntr-for-ctcu-v26-0-56c63b2edb47@oss.qualcomm.com>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIADwfImsC/43TS2rDMBAG4KsEr6ugGb276j1KF9arMSR2ajuhI
 eTuHWdRe1GJbgQaRp8G8eveTGns0tS87u7NmK7d1A09bVC/7JpwaPvPxLpIhQY5ai64Y6lv/TE
 xf5sTC/08sjyMLMzhwnK2Omlw1pvc0PnzmHL3/cTfP2h/6KZ5GG/Pu64gl/J/WGplnAVuLYqkW
 pv02zBN+69LewzD6bSnpVn4K6gNCaJKKiLBGJNBpijAlUi9IbFOaiJNK0FEBPA2lkizkhKhSho
 iXchC56xUDrxE2pVU3FRJSyR6jMpxqUUrSqRbSY2qSjoibfY+IyYrLBRIhF8SgGONpGehKQUkr
 p03VpWmRNyQwKskEslVlDbw5Km5RIotaaukIFKbHF302hNbIuWGxPqUS9QxGodBe2mLucQ16oD
 0P2rkEnXhsRUeBPX+RT4ejx+YSPeFCgQAAA==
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
        devicetree@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.14.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797398353; l=30220;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=E53H53O4FuPt3YlssDM813a6Z69h36EDmJwe0RuPKYc=;
 b=/sCkrPfNzag1khll/tRsWejWWU2YeEB8SUC9RI/4d58QLyKAq3u+4AxKN8SXAI4w9nUeWvEc2
 gKqBHUG2XwpCzc34mOSOMIyFr4a8W1c8UwBAy73Psdrbetwf2Dy//21
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Proofpoint-ORIG-GUID: P5Q0QDCIOLyeIdSuhs4cJDaNvPDUJzZd
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAyMCBTYWx0ZWRfXy2l3bvX2+xjG
 TfCC5INL5IMHIRBoB4G8nQAxUnL2vPDYPuMTABLCJuBv9+knBONTk/3S8ybKY6TuiOTJtyJVX7o
 4+Nnxp1ekqYINPAiubHdhFduDxBf67NZd0XocuAiY/jcgj8xdbLYrhyxaNm8kLGAxULdhFs+cco
 VCQdjE8V+keo0A/ifRzDc8117tkh65iNJBvJJg2bFmg0cHnBVLFBEVlRVe2oeCuDQBS5nGqN6JA
 RaGZFotr/Zkva3zw19kQgfFIg1ev/K4h0WUxW7fxEAHp6f3SweQrBw72X0EiGZQwv8fi+LQe3U6
 4A0AltGAmKrbvITiOoGowK1beEwHXSFbToxQIuAnL0IhlAjb9dmrSJbCSNZo9n39W4R5OEOe9JO
 5NTCm9kDFyqqHJrzm0aX7yotJV5A6SWGpip9B6RR0Zw75Nrl6UTYWtpCsiqIl8noZGPUqbUIk0E
 aZNloylFyP28haQSeWQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAyMCBTYWx0ZWRfX8yRH7AFz5w+4
 BnJSNVPsUuaB1hNTUCmq3Rv9UKR06+H6O/DoB7hEZ27V7ME2uAHCWiqaQ5z3fQFIKMWuNuWbQu8
 dK0+zEavOXiLmVRphJs4zSTmIs1zywM=
X-Authority-Analysis: v=2.4 cv=HvbjiETS c=1 sm=1 tr=0 ts=6b221f5d cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=COk6AnOGAAAA:8 a=Ob4xfv64Ae67StPEX0gA:9
 a=KDt1Z3mjjKGGmhnk:21 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-GUID: P5Q0QDCIOLyeIdSuhs4cJDaNvPDUJzZd
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 clxscore=1015 malwarescore=0 phishscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160020

The byte-cntr function provided by the CTCU device is used to count the
trace data entering the ETR. An interrupt is triggered if the data size
exceeds the threshold set in the BYTECNTRVAL register. The interrupt
handler counts the number of triggered interruptions.

Based on this concept, the irq_cnt can be used to determine whether
the etr_buf is full. The ETR device will be disabled when the active
etr_buf is nearly full or a timeout occurs. The nearly full buffer will
be switched to background after synced. A new buffer will be picked from
the etr_buf_list, then restart the ETR device.

The byte-cntr reading functions can access data from the synced and
deactivated buffer, transferring trace data from the etr_buf to userspace
without stopping the ETR device.

The byte-cntr read operation has integrated with the file node tmc_etr,
for example:
/dev/tmc_etr0
/dev/tmc_etr1

There are two scenarios for the tmc_etr file node with byte-cntr function:
1. BYTECNTRVAL register is configured and byte-cntr is enabled -> byte-cntr read
2. BYTECNTRVAL register is reset or byte-cntr is disabled -> original behavior

Shell commands to enable byte-cntr reading for etr0:
echo 1 > /sys/bus/coresight/devices/ctcu0/irq_enabled0
echo 1 > /sys/bus/coresight/devices/tmc_etr0/enable_sink
echo 1 > /sys/bus/coresight/devices/etm0/enable_source
cat /dev/tmc_etr0

Reset the flag of the BYTECNTR register for etr0:
echo 0 > /sys/bus/coresight/devices/ctcu0/irq_enabled0

Testing:
The series is tested on Lemans/Hamoa/Purwa with CONFIG_PROVE_LOCKING,
CONFIG_PROVE_RAW_LOCK_NESTING and CONFIG_DEBUG_ATOMIC_SLEEP enabled, and
no kernel warning was reported.

byte-cntr, via sysfs and /dev/tmc_etrX (17 test cases):
- streaming the trace data across buffer switches, and the drain of the
  last buffer once the trace is stopped
- the generic read of a stopped trace with irq_enabled set, and the
  fallback to the generic read for the reserved mode.
- mutual exclusion of the byte-cntr and the generic read sessions, also
  once the trace is stopped, and the trace can't be restarted while a
  byte-cntr session is open
- irq_enabled is refused while the byte-cntr is armed or a session is
  open
- a blocked reader is terminated by a signal
- open/close and trace restart stress
- rmmod is refused while a session is open or the trace path is enabled,
  rmmod/modprobe racing with open/close of the ETR, and module reload

perf (cs_etm with the ETR as the sink):
- CPU wide and per-task traces, repeated short sessions, and a sysfs
  enable while the sink is used by perf

stress (20mins, etm as the source, a 32 MiB ETR buffer):
- concurrent workers with random timing: two byte-cntr readers with
  random lifetimes and read sizes, open/close of the ETR, trace
  enable/disable, irq_enabled toggles, readers stopped/continued and
  terminated by signals, and buffer mode changes
- about 11.7 GB of trace data was read with 8899 byte-cntr interrupts,
  no reader hung, no kernel warning or memory leak (kmemleak) was
  reported, and byte-cntr worked normally after the run
- a single reader streaming the trace of etm at full rate saw no data
  overwrite

---
Changes in v26 - addressing Sashiko comments
1. coresight: core: refactor ctcu_get_active_port and make it generic:
   - Describe the NULL check of in_conns in coresight_get_in_port() and
     the port number check in ctcu_set_etr_traceid() in the commit
     message.
2. coresight: tmc: add create/clean functions for etr_buf_list:
   - Reject the etr_bufs of the CATU mode when the list is created, as
     for the reserved mode, so that a byte-cntr open falls back to the
     generic read when the CATU mode is used, e.g. as a fallback of the
     auto mode.
   - Read drvdata->etr_mode with READ_ONCE(), it's written from sysfs.
3. coresight: tmc: add a function to switch the ETR to a free etr_buf:
   - Don't switch the etr_buf after tmc_shutdown(), which resets
     drvdata->etr_buf with the mode left as sysfs.
   - Drop the CATU mode check of the switch, the list can't hold the
     etr_bufs of the CATU mode now.
4. dt-bindings: arm: add an interrupt property for Coresight CTCU:
   - Add minItems: 1 to interrupts, for the CTCUs serving one ETR.
5. coresight: ctcu: enable byte-cntr for TMC ETR devices:
   - Return at once in ctcu_byte_cntr_stop() for a perf path, the
     byte-cntr is never started for it and its disable runs in the
     atomic context of perf, where wake_up() can't be called. This also
     keeps a perf disable from stopping the byte-cntr of a sysfs trace
     enabled meanwhile.
   - Propagate -EPROBE_DEFER of of_irq_get(), don't log an error for an
     absent IRQ as the interrupts are optional, and keep the trigger
     type of the DT for the IRQ.
   - Don't let a generic read session go through the byte-cntr ops in
     tmc_etr_get_sysfs_trace().
   - Only disable the IRQ wake on close if enable_irq_wake() succeeded.
   - Wake up the reader only when the threshold is reached.
   - Reset the IRQ count before the etr_buf is switched, so the
     interrupts of the new etr_buf are not dropped.
   - Use scoped_guard() for the lock in tmc_read_prepare_byte_cntr().
   - Read etr_drvdata->etr_mode with READ_ONCE().
- Link to v25: https://lore.kernel.org/r/20261214-enable-byte-cntr-for-ctcu-v25-0-3b2a3b132149@oss.qualcomm.com

Changes in v25 - addressing Sashiko comments
1. coresight: tmc: add a function to switch the ETR to a free etr_buf:
   - Don't switch the etr_bufs of the CATU mode in
     tmc_etr_switch_buf_node(), the CATU is only programmed with the
     etr_buf in use when the path is enabled.
2. coresight: ctcu: enable byte-cntr for TMC ETR devices:
   - Check whether a byte-cntr read session is in progress before the
     sink mode in tmc_read_prepare_byte_cntr(), so that the generic read
     is rejected with -EBUSY while the etr_buf_list of the session is not
     set up yet or is already cleaned, even if the trace has stopped.
   - Don't start the byte-cntr in ctcu_byte_cntr_start() unless the sink
     is disabled, so a sysfs enable while the sink is used by perf
     doesn't program the byte-cntr register before the sink enabling
     fails.
   - Extend the comment in ctcu_byte_cntr_start() to explain why a
     byte-cntr read session of the previous trace isn't checked.
   - Pin the CTCU module while the tmc driver calls the byte-cntr ops, so
     that unloading it can't free the CTCU device or the ops in use. Add
     an owner field to tmc_sysfs_ops for the module providing the ops.
   - Fix the comment of ctcu_platform_remove(), the device is only removed
     by unloading the module as the bind attributes are suppressed.
   - Document that concurrent readers of one file descriptor are not
     supported by the byte-cntr read, as with the generic read.
   - Update the Date and KernelVersion of the irq_enabled ABI entry to
     December 2026 and 7.6.
   - Don't reset the byte-cntr register in ctcu_platform_remove(). No
     path can be enabled then as it pins the module, so the CTCU may be
     unpowered, e.g. when the sink was left enabled by a generic read.
     The register is reset by ctcu_byte_cntr_stop() when the path is
     disabled.
   - Don't start the byte-cntr for the CATU buffer mode.
   - Rename the spinlock of the byte-cntr ops in the tmc driver, and fix
     some comments.
- Link to v24: https://lore.kernel.org/r/20261120-enable-byte-cntr-for-ctcu-v24-0-2d792c6b4819@oss.qualcomm.com

Changes in v24
1. coresight: tmc: add create/clean functions for etr_buf_list:
   - Allocate all the nodes at once, as their number is known, and the
     buffers first into a local list, and add the list to the
     etr_buf_list in one critical section once the state of the sink is
     checked again, instead of adding every node as it is allocated. The
     array of the nodes is freed at once when the list is cleaned. The
     drvdata is not touched on failure, so drop the special handling of
     the live sysfs_buf when cleaning up.
   - Don't set up the drvdata->sysfs_buf in tmc_create_etr_buf_list(),
     it is done by the sink enabling only. The live sysfs_buf is wrapped
     into the first node and the new nodes are free.
   - Use a common helper to check the state of the sink and a single
     exit path, instead of repeating the unlock, kfree and return.
   - Fail with -EBUSY if the etr_buf_list already exists, as there must
     be only one owner of the list.
   - Rename the is_free of the etr_buf_node to free.
   - Fix a typo in the commit message.
2. coresight: tmc: add a function to switch the ETR to a free etr_buf:
   - Remove tmc_etr_reset_sysfs_buf(), __tmc_etr_enable_hw() programs the
     RRP/RWP/STS.Full for the ETR retaining them, and the other ETRs
     reset them when disabled.
   - Rename the is_free of the etr_buf_node to free.
   - Keep the switched out buffer as the current one if the ETR fails to
     restart in tmc_etr_switch_buf_node(), as the ETR may retain its
     pointers, so a later sync matches the hardware.
3. coresight: ctcu: enable byte-cntr for TMC ETR devices:
   - Drop the buf_node before the etr_buf_list is freed in
     tmc_read_unprepare_byte_cntr(), so a reader entering while reading
     is still set can't use the freed node.
   - Stop the byte-cntr in tmc_read_prepare_byte_cntr() when it can't
     serve the trace (e.g. the buffer is of the reserved mode) and the
     generic read is used instead, so the enable flag and the byte-cntr
     register are not left set if the path is disabled with the generic
     read still open.
   - End the byte-cntr reading with -ENODEV in tmc_byte_cntr_get_data()
     whenever the byte-cntr is stopped while the sink is still running,
     instead of checking the removing flag, which is not ordered with the
     enable flag. The generic read can't be used for the unsynced buffer
     in use.
   - Start the byte-cntr even if the byte-cntr read of the previous trace
     is still in progress: the sink can't be enabled while its
     etr_buf_list exists, and ctcu_byte_cntr_stop() stops the byte-cntr if
     the enabling of the path fails. A trace enabled while the read is
     being finished or prepared now gets the byte-cntr.
- Link to v23: https://lore.kernel.org/r/20261118-enable-byte-cntr-for-ctcu-v23-0-67fd9db6bc0e@oss.qualcomm.com

Changes in v23 - addressing Sashiko comments
1. coresight: ctcu: enable byte-cntr for TMC ETR devices:
   - Serialize the readers of tmc_byte_cntr_get_data() with a per-port
     mutex, so multiple readers of the same file descriptor can't race on
     the buf_node and cause a NULL pointer dereference.
   - Don't start byte-cntr for a sink in the reserved buffer mode, as the
     reserved buffers share one memory region and can't be switched.
   - Return -EBUSY from read_prepare() when a generic read session is in
     progress, instead of marking byte-cntr as reading temporarily, which
     misleads the reader of that session.
   - Start the byte-cntr function only with the first path of a sink, by
     checking the mode of the sink, instead of the enable flag. A path
     enabled later can't start byte-cntr on a running sink, which would
     otherwise leak the enable flag if the enabling of that path fails.
   - Reject changing irq_enabled while the byte-cntr function is running,
     so the generic read can't be forced on an armed byte-cntr. Update the
     ABI file accordingly.
   - Disable the byte-cntr IRQ in ctcu_platform_remove() when byte-cntr is
     running, as ctcu_byte_cntr_stop() skips the register once the enable
     flag is cleared.
- Link to v22: https://lore.kernel.org/r/20261110-enable-byte-cntr-for-ctcu-v22-0-05d48c0eb110@oss.qualcomm.com

Changes in v22 - addressing Sashiko comments
1. coresight: tmc: add create/clean functions for etr_buf_list:
   - Don't free the live sysfs_buf when tmc_create_etr_buf_list() fails,
     even if the sink was disabled while the lock was dropped for the
     allocation. The buffer holds the captured trace data.
   - Fail with -EINVAL if the wrapped sysfs_buf or a newly allocated
     buffer is of the reserved mode, as the reserved mode may be selected
     after the sink was enabled or while the buffers are allocated.
   - Allocate the buffers of the list with the size of the live sysfs_buf,
     so all of them match, and match the IRQ threshold, even if the
     buffer_size was changed after the sink was enabled.
2. coresight: tmc: add a function to switch the ETR to a free etr_buf:
   - Don't pick a buffer which is being read when switching, so the ETR
     can't be restarted into it.
3. coresight: ctcu: enable byte-cntr for TMC ETR devices:
   - Don't treat a zero-length read as the end of the buffer in
     tmc_byte_cntr_get_data(), which dropped the unread data.
   - Don't call the byte-cntr read_unprepare() when closing a generic
     read session (drvdata->reading is set), so it can't tear down the
     state of another session or unbalance disable_irq_wake() and
     module_put().
   - Return the errors of read_prepare() to open(), except the -EINVAL
     and -ENODEV which mean byte-cntr is not applicable, instead of
     falling back to the generic read, which stops the ETR.
   - Start the byte-cntr function only once for a sink: a path enabled on
     a running sink keeps the threshold programmed by the first path, and
     no start while the previous byte-cntr read is still in progress.
   - Return -ENODEV from tmc_byte_cntr_get_data() when the CTCU device is
     removed while the sink is still running, instead of reading the
     buffer in use which is not synced.
   - Drop the byte-cntr ops after the sessions ended and before the CTCU
     device is unregistered, instead of when the devres is released.
     Each device drops its ops user only once.
   - Make ctcu_byte_cntr_init() return the error of
     devm_add_action_or_reset() and fail the probe.
   - Describe in the ABI file when the irq_enabled takes effect.
- Link to v21: https://lore.kernel.org/r/20261102-enable-byte-cntr-for-ctcu-v21-0-231e069b7853@oss.qualcomm.com

Changes in v21:
1. coresight: tmc: add create/clean functions for etr_buf_list:
   - Make the byte-cntr read and the generic sysfs read of the TMC
     exclusive: tmc_create_etr_buf_list() returns -EBUSY if a generic
     read is in progress and tmc_read_prepare_etr() returns -EBUSY if the
     etr_buf_list is not empty.
   - Wrap the live sysfs_buf into the list only while the sink is enabled
     in sysfs mode, and keep it in tmc_clean_etr_buf_list() only in that
     mode, as the sink enable path may reuse or free the sysfs_buf
     otherwise.
   - Don't create the list in the reserved buffer mode, as all the
     etr_buf of this mode share the same reserved region.
   - Fixed the kernel-doc of struct etr_buf_node and
     tmc_create_etr_buf_list().
2. coresight: tmc: add a function to switch the ETR to a free etr_buf (new):
   - Move the buffer switch out of the byte-cntr patch to a TMC helper,
     which stops the ETR, swaps the etr_buf and restarts the ETR in one
     critical section. The switch was done in three separate critical
     sections before, so tmc_disable_etr_sink() could run in between and
     leave drvdata->etr_buf out of sync with the hardware.
3. coresight: ctcu: enable byte-cntr for TMC ETR devices:
   - Fixed the drain of the last etr_buf after the trace is stopped:
     tmc_etr_get_sysfs_trace() falls back to the generic read when
     byte-cntr has no more data (v20 returned EOF and lost the last
     etr_buf). Other results of the byte-cntr read, such as the one of a
     signal, are returned as they are.
   - Program and reset the byte-cntr register when the path is enabled
     and disabled, instead of in the read prepare/unprepare. The CTCU may
     be powered off once the trace path is released, and accessing its
     register from the read unprepare, which runs when the file is
     closed after the trace is stopped, hangs the bus.
   - Serialise the CTCU register programming with the ATID programming
     with drvdata->spin_lock, as both unlock and lock the same register.
   - Fixed the use-after-free of the byte-cntr data between
     ctcu_platform_remove() and the read unprepare: the remove waits for
     a completion which is the last access of the read unprepare, and a
     new path can't start byte-cntr once the device is being removed.
   - Wake up the blocked reader once the byte-cntr is stopped, instead of
     waiting for the timeout.
   - Start byte-cntr in ctcu_enable() only in sysfs mode and after the
     trace ID is set.
   - Check the interrupt returned by of_irq_get() against 0.
   - Report the interrupt overwrite of the etr_buf which is handed over
     for reading, instead of the one which is tracing.
   - Make byte_cntr_sysfs_ops static and fixed the kernel-doc of the
     structs in coresight-ctcu.h.
   - Count the byte-cntr interrupts since the trace is started, and not reset
     the count when the read session starts, so the first etr_buf is switched
     at the right fill level for a reader which opens after the trace started.
   - Ignore the ports which are not initialized by ctcu_byte_cntr_init().
   - Updated the commit message.
- Link to v20: https://lore.kernel.org/r/20261030-enable-byte-cntr-for-ctcu-v20-0-bd5c3ac9f916@oss.qualcomm.com

Changes in v20:
1. coresight: core: refactor ctcu_get_active_port and make it generic:
   - Check the port number returned by coresight_get_in_port() against
     ETR_MAX_NUM in ctcu_set_etr_traceid() to avoid an out-of-bounds
     access of the per-port arrays with a bad DT port number.
2. coresight: tmc: add create/clean functions for etr_buf_list:
   - Take drvdata->sysfs_buf and add the first node to etr_buf_list in
     one critical section, and do all etr_buf_list updates (add and
     delete) with drvdata->spinlock held.
   - Return -EBUSY from tmc_etr_get_sysfs_buffer() while etr_buf_list is
     not empty, so the ETR sink enable path cannot free or replace a
     buffer that is still owned by the list during a byte-cntr session.
3. coresight: ctcu: enable byte-cntr for TMC ETR devices:
   - Fixed a NULL pointer dereference in ctcu_get_byte_cntr() when the
     opened ETR is not connected to a CTCU device, since the byte-cntr
     sysfs ops are global to all the TMC ETRs.
   - Fixed the sysfs read fallback: tmc_byte_cntr_get_data() now returns
     -EINVAL unless a byte-cntr read session is active, and
     tmc_etr_get_sysfs_trace() falls back to the generic read only for
     -EINVAL. Errors and EOF of the byte-cntr read are returned as-is
     instead of reading the live buffer.
   - Fixed a race between the buffer switch and the sink disable path:
     tmc_etr_enable_disable_hw() now checks the sink mode with
     drvdata->spinlock held, so the ETR is not restarted after the sink
     has been disabled.
   - tmc_read_prepare_byte_cntr(): check irq_enabled with the
     byte_cntr_data->spin_lock held, and clear reading under the lock
     and wake up the waiter on the buffer list allocation failure path.
   - Pin the module with try_module_get() for the duration of a byte-cntr
     read session, so unloading the module fails with -EBUSY instead of
     blocking in ctcu_platform_remove(). Documented that a manual unbind
     still waits for the tmc_etr file to be closed.
   - Dropped IRQF_SHARED from the byte-cntr interrupt: the handler does
     not check the interrupt source.
   - Read curr_buf with drvdata->spinlock held and handle a missing
     current node in ctcu_byte_cntr_switch_buffer().
   - Initialize the lock and waitqueue of every port before requesting
     its interrupt, skip the ports without a registered IRQ in
     ctcu_platform_remove(), and only expose irq_enabled for the ports
     with a registered IRQ.
   - Refcount the byte-cntr sysfs ops registration across CTCU devices
     with a devm action, so removing one CTCU no longer disables
     byte-cntr for the others. Replaced the single-CTCU-instance comment
     on byte_cntr_sysfs_ops accordingly.
- Link to v19: https://lore.kernel.org/r/20260625-enable-byte-cntr-for-ctcu-v19-0-8fbbf22e8381@oss.qualcomm.com

Changes in v19:
1. coresight: tmc: add create/clean functions for etr_buf_list:
   - Simplified the kernel-doc "Locking:" note on tmc_create_etr_buf_list()
     and tmc_clean_etr_buf_list() to state only the required contract
     (caller must guarantee exclusive access to drvdata->etr_buf_list),
     dropping the over-specific call-path details.
   - Lock the required code block in create/clean functions.
2. coresight: ctcu: enable byte-cntr for TMC ETR devices:
   - Fixed a stale reading-state / double-free when irq_enabled was
     cleared between prepare and unprepare: the byte-cntr read_unprepare
     would return an error and tmc_read_unprepare_etr() would fall back
     to the normal unprepare path, freeing drvdata->sysfs_buf while it
     was still owned by the byte-cntr buffer list. irq_enabled_store()
     now returns -EBUSY while byte_cntr_data->reading is set, so the flag
     can no longer change mid-session, and tmc_read_unprepare_byte_cntr()
     additionally guards on byte_cntr_data->reading.
   - Moved enable_irq_wake()/disable_irq_wake() out of the
     byte_cntr_data->spin_lock critical section in
     tmc_read_prepare_byte_cntr()/tmc_read_unprepare_byte_cntr().
     irq_set_irq_wake() may sleep on slow-bus irqchips, so it must not
     be called under a raw spinlock. The threshold IRQ is already
     disabled by the in-lock register write before disable_irq_wake() on
     the unprepare path, so no wake event can race in the gap.
   - Added a comment on the byte_cntr_sysfs_ops pointer documenting the
     single-CTCU-instance-per-system assumption.
- Link to v18: https://lore.kernel.org/r/20260507-enable-byte-cntr-for-ctcu-v18-0-2b2d590463a3@oss.qualcomm.com

Changes in v18:
1. add a NULL check for the in_conns instance in patch 1.
2. fix a bug in patch 2: the tmc_alloc_etr_buf never return NULL and the
   previous check for the return value is incorrect.
3. add more kernel_doc description for tmc_clean_etr_buf_list function
   in patch 2
- Link to v17: https://lore.kernel.org/r/20260421-enable-byte-cntr-for-ctcu-v17-0-9cf36ff55fc0@oss.qualcomm.com

Changes in v17:
1. fix race issue during allocat buffer.
2. fix user after free issue observed when remove module.
- Link to v16: https://lore.kernel.org/r/20260323-enable-byte-cntr-for-ctcu-v16-0-7a413d211b8d@oss.qualcomm.com

Changes in v16:
1. Remove lock/unlock processes in patch "coresight: tmc: add create/clean
   functions for etr_buf_list" because we are allocating/freeing memory.
- Link to v15: https://lore.kernel.org/r/20260313-enable-byte-cntr-for-ctcu-v15-0-1777f14ed319@oss.qualcomm.com

Changes in v15:
1. add lockdep_assert_held in patch "coresight: tmc: add create/clean
   functions for etr_buf_list"
2. optimize tmc_clean_etr_buf_list function
3. optimize the patch "enable byte-cntr for TMC ETR devices" according
   to Suzuki's comments
   - call byte_cntr_sysfs_ops from etr_sysfs_ops
   - optimize the lock usage in all functions
   - remove the buf_node parameter in etr_drvdata, move it to
     byte_cntr_data
   - move the tmc_reset_sysfs_buf function to tmc-etr.c
   - add a read flag to struct etr_buf_node to allow updating pos while
     traversing etr_buf_list during data reads.
Link to v14: https://lore.kernel.org/r/20260309-enable-byte-cntr-for-ctcu-v14-0-c08823e5a8e6@oss.qualcomm.com

Changes in V14:
1. Drop the patch: integrate byte-cntr's sysfs_ops with tmc sysfs file_ops
2. Replace tmc_sysfs_ops with byte_cntr_sysfs_ops in byte_cntr_start
   function and restore etr_sysfs_ops in byte_cntr_unprepare function.
3. Remove redundant checks in byte‑cntr functions.
Link to V13: https://lore.kernel.org/all/20260223-enable-byte-cntr-for-ctcu-v13-0-9cb44178b250@oss.qualcomm.com/

Changes in v13:
1. initilize the byte_cntr_data->raw_spin_lock before using.
2. replace kzalloc with kzalloc_obj.
Link to V12: https://lore.kernel.org/all/20260203-enable-byte-cntr-for-ctcu-v12-0-7bf81b86b70e@oss.qualcomm.com/

Changes in v12:
1. Add a new function for retrieving the CTCU's coresight_dev instead of
   refactor the existing function.
Link to v11: https://lore.kernel.org/r/20260126-enable-byte-cntr-for-ctcu-v11-0-c0af66ba15cf@oss.qualcomm.com

Changes in v11:
1. Correct the description in patch1 for the function coresight_get_in_port.
2. Renaming the sysfs_ops to tmc_sysfs_ops per Suzuki's suggestion.
Link to v10: https://lore.kernel.org/r/20260122-enable-byte-cntr-for-ctcu-v10-0-22978e3c169f@oss.qualcomm.com

Changes in v10:
1. fix a free memory issue that is reported by robot for patch 2.
Link to v9: https://lore.kernel.org/r/20251224-enable-byte-cntr-for-ctcu-v9-0-886c4496fed4@oss.qualcomm.com

Changes in v9:
1. Drop the patch: add a new API to retrieve the helper device
2. Add a new patch to refactor the tmc_etr_get_catu_device function,
   making it generic to support all types of helper devices associated with ETR.
3. Optimizing the code for creating irq_threshold sysfs node.
4. Remove interrupt-name property and obtain the IRQ based on the
   in-port number.
Link to v8: https://lore.kernel.org/r/20251211-enable-byte-cntr-for-ctcu-v8-0-3e12ff313191@oss.qualcomm.com

Changes in V8:
1. Optimizing the patch 1 and patch 2 according to Suzuki's comments.
2. Combine the patch 3 and patch 4 together.
3. Rename the interrupt-name to prevent confusion, for example:etr0->etrirq0.
Link to V7 - https://lore.kernel.org/all/20251013-enable-byte-cntr-for-ctcu-v7-0-e1e8f41e15dd@oss.qualcomm.com/

Changes in V7:
1. rebased on tag next-20251010
2. updated info for sysfs node document
Link to V6 - https://lore.kernel.org/all/20250908-enable-byte-cntr-for-tmc-v6-0-1db9e621441a@oss.qualcomm.com/

Changes in V6:
1. rebased on next-20250905.
2. fixed the issue that the dtsi file has re-named from sa8775p.dtsi to
   lemans.dtsi.
3. fixed some minor issues about comments.
Link to V5 - https://lore.kernel.org/all/20250812083731.549-1-jie.gan@oss.qualcomm.com/

Changes in V5:
1. Add Mike's reviewed-by tag for patchset 1,2,5.
2. Remove the function pointer added to helper_ops according to Mike's
   comment, it also results the patchset has been removed.
3. Optimizing the paired create/clean functions for etr_buf_list.
4. Remove the unneeded parameter "reading" from the etr_buf_node.
Link to V4 - https://lore.kernel.org/all/20250725100806.1157-1-jie.gan@oss.qualcomm.com/

Changes in V4:
1. Rename the function to coresight_get_in_port_dest regarding to Mike's
comment (patch 1/10).
2. Add lock to protect the connections regarding to Mike's comment
(patch 2/10).
3. Move all byte-cntr functions to coresight-ctcu-byte-cntr file.
4. Add tmc_read_ops to wrap all read operations for TMC device.
5. Add a function in helper_ops to check whether the byte-cntr is
enabkled.
6. Call byte-cntr's read_ops if byte-cntr is enabled when reading data
from the sysfs node.
Link to V3 resend - https://lore.kernel.org/all/20250714063109.591-1-jie.gan@oss.qualcomm.com/

Changes in V3 resend:
1. rebased on next-20250711.
Link to V3 - https://lore.kernel.org/all/20250624060438.7469-1-jie.gan@oss.qualcomm.com/

Changes in V3:
1. The previous solution has been deprecated.
2. Add a etr_buf_list to manage allcated etr buffers.
3. Add a logic to switch buffer for ETR.
4. Add read functions to read trace data from synced etr buffer.
Link to V2 - https://lore.kernel.org/all/20250410013330.3609482-1-jie.gan@oss.qualcomm.com/

Changes in V2:
1. Removed the independent file node /dev/byte_cntr.
2. Integrated the byte-cntr's file operations with current ETR file
   node.
3. Optimized the driver code of the CTCU that associated with byte-cntr.
4. Add kernel document for the export API tmc_etr_get_rwp_offset.
5. Optimized the way to read the rwp_offset according to Mike's
   suggestion.
6. Removed the dependency of the dts patch.
Link to V1 - https://lore.kernel.org/all/20250310090407.2069489-1-quic_jiegan@quicinc.com/

Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>

---
Jie Gan (8):
      coresight: core: refactor ctcu_get_active_port and make it generic
      coresight: tmc: add create/clean functions for etr_buf_list
      coresight: tmc: add a function to switch the ETR to a free etr_buf
      coresight: tmc: introduce tmc_sysfs_ops to wrap sysfs read operations
      coresight: etr: add a new function to retrieve the CTCU device
      dt-bindings: arm: add an interrupt property for Coresight CTCU
      coresight: ctcu: enable byte-cntr for TMC ETR devices
      arm64: dts: qcom: lemans: add interrupts to CTCU device

 .../ABI/testing/sysfs-bus-coresight-devices-ctcu   |  13 +
 .../bindings/arm/qcom,coresight-ctcu.yaml          |  11 +
 arch/arm64/boot/dts/qcom/lemans.dtsi               |   3 +
 drivers/hwtracing/coresight/Makefile               |   2 +-
 drivers/hwtracing/coresight/coresight-core.c       |  27 ++
 .../hwtracing/coresight/coresight-ctcu-byte-cntr.c | 515 +++++++++++++++++++++
 drivers/hwtracing/coresight/coresight-ctcu-core.c  | 197 +++++++-
 drivers/hwtracing/coresight/coresight-ctcu.h       |  96 +++-
 drivers/hwtracing/coresight/coresight-priv.h       |   2 +
 drivers/hwtracing/coresight/coresight-tmc-core.c   |  55 +--
 drivers/hwtracing/coresight/coresight-tmc-etr.c    | 441 +++++++++++++++++-
 drivers/hwtracing/coresight/coresight-tmc.h        |  47 ++
 12 files changed, 1331 insertions(+), 78 deletions(-)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20260309-enable-byte-cntr-for-ctcu-ff86e6198b7f

Best regards,
-- 
Jie Gan <jie.gan@oss.qualcomm.com>

