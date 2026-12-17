Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501845;
	b=D0+7gOtG8zpmcyNUWMcmSn2kDypgLaWSeDymHGVuGzyiTYKVGk2H//AUgSnFC8tGXlNl
	 IGjUGz9f3TbFMSOTp5iHLE7CX3Kg8pUhvipMxkPw5qqsxJ05T9RLGd6uNl3yP+QFhzV1u
	 OxHSDwldAz0RFu4Ws7vYuCsRRT7t0d0v1h3hA09qfgkVs3kGTDVD4q/Wm6dFV9Of6WgZF
	 s66NsSC8GDni3TmBtqDnVlGRiqyP9lBBz0OjG0apaXUMJd1W6uJ0HkRh+UN3iNoYhhZv4
	 0LXMEat9cD/Up9YlMEvHA8lAwqejKR0HcJaPd0icO9zn658jVfYjhrvMTpKUuarPWzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501845;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ERB39PjScUh1iMIaQg053+yzm1ZcFhSJOwd7HH/Rbkc=;
	b=Ch8puGVuA04Q7t1tbHCSC88xrVxPaR7+HsTPXA6q5Nlzlp23Iww124VQYPc3FGJSEH0m
	 HhHRjCxKMsd1+M3e8HVPls94IfI45bUua2171/jvegdNctLQyIpECFNaxUXDnr5Z/eeXK
	 qiFGjx6Ula3E3T3Korr/dGMaGWHAqC7n2iGcz5WgZqvMQECeKLce7BMrCYzaRXaGeOnlU
	 t0073Hv/QHuzs9F9I5UjQ1l9/+mpFPNFxE29cSda4IgvRR+d2oz292SjiBG42TA0s4m89
	 7px9Ct1il5kvhnoVxhEK2z6x8ooTV3AE9L/8XmPxdQ6EygDKahtPrypojGiL/T09zmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BDOr107U;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VWkNZZMG;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12BE0606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:04:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12BE0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BDOr107U;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VWkNZZMG
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH9NJwJ173023
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:04:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=ERB39PjScUh1iMIaQg053+
	yzm1ZcFhSJOwd7HH/Rbkc=; b=BDOr107UKv7f9eBuGo/FWlraqI48t2Yf+VJYqr
	fTBNmLSpSXwcaB6OMRfVOK2p23Rq/x9xfzp48lCDzra+HUNHZtb5dVRIYKozggMT
	JCRrodreyy7lN2IhREBm6unYMhDvJbFI2fvPdTxHSawHpXyA9JE1aYMco3ADNSW8
	F4xUYGo0XR9WI9Jvm6t6OFPWisN+uCBDMUsVoogSWoatb8cDNdhZ9FKBAlX4nLBa
	hK74avQ82oPyzoFnHPY1mcbJ4IKA4VgboKi9fNN0fOSfDLWOjkBUxzyLK2txsDGk
	BWzzZEHh1ayImb0yJ4XHbpeBcRBRQqC6x7BWKWAD7M90pFIQ==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmbb2rksa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:04:02 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f0e3ffabe0so8401515ad.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 02:04:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797501842; x=1798106642; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ERB39PjScUh1iMIaQg053+yzm1ZcFhSJOwd7HH/Rbkc=;
        b=VWkNZZMGXDSLy6KMiIk8VXv3jMz+nq8+7i2gMe6LTpnxnKePK2BXqra7EEnJaBeAZS
         JKzrQpBrIQQRSokKxfClQGYOPdezEtQQFpdKSvEOm9cUyZAdm4puAQ0DL2XUTTtDrqU4
         jy+DYv+39s7yNE9qQr2imiFLp6ZDzfZzw4sg/4FvAF/3KnqXiDSk3/WHfdXyxuH2NpYl
         baYMtEQ25Yqc5B9mexWnPFsaCVWlos82fQpde0PzZR3hhEKHCNaYiDzq9CI1fbjNxH/p
         Rw8VRg+0cBsAblLULYKFiCBpdJP10u634Nl/OvfrpoIJAe1hScIpEI2WDu2Q1ujyAZl+
         cE+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501842; x=1798106642;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ERB39PjScUh1iMIaQg053+yzm1ZcFhSJOwd7HH/Rbkc=;
        b=fyk9spN0OPeeLJ/GPf0cjYB0pndjIfe4KWk19A1CXUyVLdNe3o1BS9DIMoOKEr9Oj2
         voTygSTrSZgSfGCZNASSsk73gixMIPqmoS+ccRNQmNADGEbrYsx/pnIbfoECEWxMrANk
         BrFUVBcPTicRMt400DNQ9TvGVaxgATgJYZzpAgzBWvGTyOodmibQKq9tfnKjeFrKh7xo
         QgAdozGAgXfDiG9zfi8Fk/i1lduBY65MS/YI8AQcD1r8MevCjqq/gt9Juz/KXhREd7AU
         V/iGXb9xwoXeXjYRetgg+BjpzPvz9Wu+w7eIFe9kd71GmxPM3GfCnRE4FEGsNpwKvLK4
         ECjg==
X-Forwarded-Encrypted: i=1; AL+hErFIFA1FDh6cvEX5AbVtc9nbYUHO0yNMPVlTavI83lZp1X8kkKIYxde/S4LCl/Ynr1HpZyWPXJ2GQP4iqNc=@vger.kernel.org
X-Gm-Message-State: AB4q+uE4CbfGkLlbLithPE/SUHp5g+w7O2k42rgiKtHnNUaWKWkPG5Cr
	HA1teOAdWRK40Vq2nDvclwiAN5J3ZrX0IRhIqoIR3kRgRSRYi/kWe+PNMQdT9DW0Z0r0Nke/ATj
	IxwgMK1P4IY8EQCyVZv/Ft7B943fNzYTTmKZwG7r5XnhakRSPgQXigjNMS97d0kG9Tt8=
X-Gm-Gg: AZFdTZfS7hx+kYMCvtYxG3v2v4RIWAAiUKf8sIzmPoZNCfPZeuxDbil6igQSqIyx6vG
	TXCeb6PFkYWX+8obmZclcX2QZZCLcvfonX2Z7PHz1GUmjpyscA7NzjlKqvrFtVjl82XF0GLw6yq
	f1YNAoKSzevl8JMJJvwm9DOdd6dpWgxtjIJGosBJO5p0+mSvzk54yzP0f7SeRpa1M55N70EqiUF
	BMmslS0ZretNuoFloQ7LqV1vr04SozzkPOU6APibDcuwhU/7eBEAeLmQBuiAXtt9zWkfjl6gnzE
	ZvhEeDiyqMRQvnYKZSEY8X6LDqmwDsc5cuyHVyc2ohMK+W2NzJfRT4zxAF/t5NPZyKkY/j+PyIS
	MAQjWRLbVNVU4zNwXcEpaSE1/n0o2krm+bWMyfV7xNtna4sWJTpeeghxTn0OOtbU0RyLnA7DZXr
	TI/hTxANb/gHaeLDu9sDjCNa8Nl9TCKomsowyt99tYd+298m5urw==
X-Received: by 2002:a17:902:f608:b0:2f5:550a:e884 with SMTP id d9443c01a7336-2f5550ae954mr8502225ad.26.1797501841002;
        Thu, 17 Dec 2026 02:04:01 -0800 (PST)
X-Received: by 2002:a17:902:f608:b0:2f5:550a:e884 with SMTP id d9443c01a7336-2f5550ae954mr8501715ad.26.1797501840275;
        Thu, 17 Dec 2026 02:04:00 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e3e88sm71826335ad.9.2026.12.17.02.03.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:03:59 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Subject: [PATCH v27 0/8] coresight: ctcu: Enable byte-cntr function for TMC
 ETR
Date: Thu, 17 Dec 2026 18:03:23 +0800
Message-Id: <20261217-enable-byte-cntr-for-ctcu-v27-0-a74e60dc9011@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAG2zI2sC/43TzW7DIAwH8Fepch4VNmBgp73HtEP4WiN1zZa01
 aqq7z6nhzWHgXZBwjI/LPTn2s15GvLcPW+u3ZTPwzyMB96gfdp0cdcf3rMYEhc6lEhSSS/yoQ/
 7LMLlmEU8HCdRxknEYzyJUhxlAu+CLR2f/5xyGb7v+Osb73fDfByny/2uM+il/B+WW4UUUTqHK
 pveZXoZ53n7der3cfz42PLSLfwZzIoE1SQNk2CtLaBzUuBrJK1IbJPEpO01qIQAwaUaaR+kRmi
 Slkkfi6JSjClR1kj3II20TdIxiQGT8VKT6lWN9A+S0DRJz6QrIRTE7JSDConwSwJIbJH8LDylg
 izJB+tMbUrEFQmySSKT0iTtosyBm2ukWpOuSSomyZbkU6DAbI3UKxLbUy5Rx2Q9RgraVXOJj6g
 D8v9okUvUVcBeBVDcWyVpTVKTXKJuKBKzOQVt/yBvt9sP5IUrsV0EAAA=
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797501831; l=31877;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=0oMz0cCSFWuRi79rp1CuyqgBDQRjnV5nEXBfkX/B5/c=;
 b=3H1k+8pZV/0dCcSvrTn+76LS6UkGXWUar8FNsCoVWoVpTE2FuNgxT3qUrKFyuRCASL76JGmtm
 cR0rznpBJsVDTC+j8U3I8IhpzqthUZpLUyOvOf7mkc8GzAfbv78ejQk
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Proofpoint-ORIG-GUID: xf5jQdk3BUEUqeSlQQPgA38R2nQ0bSbD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzOSBTYWx0ZWRfX4UKqYuWIodAc
 5EeqbkbvOZ2khYQ5XdW94+RT6d2nXyQP7cdendEwW5hmLSF8PK99yXN8NbmO63os6Ta6XW2+2S4
 UKY0atvFPvgk0vnoZ/lnMaRHicvN5to=
X-Authority-Analysis: v=2.4 cv=WrW+otfv c=1 sm=1 tr=0 ts=6b23b392 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=COk6AnOGAAAA:8 a=OGgxLFPqzhw2MS6SULcA:9
 a=XetZ6Yl5TPYUb_w_:21 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzOSBTYWx0ZWRfXx6t/0RJLB1D0
 qt4jS17E4g4tC0q4XdvwkWjIYh70OEN+X58ZAC2d3CBTV9fe6ohJMbRmGiKbhp7J4oO9PihhXjv
 qJS5jObWFDfwApB0bbfY1V7uEUNel0MoD2X9sUuh9SkuZemPnZEJVLjt4CF/eVFby/W2KmHZbeA
 FHCe+czQWUQF/eq9oeS58Dh8TuSPmfn2kZfUVf+rKELwY/lRoQc9jsGXOudpSOLvcce+NxQEOU0
 /QWnnzBknVjH42bCZ1GDQju6YtrkQ4s4rAAYxFD31GFs2Usso2eVzTp2pGwT+q9gWiFCfSdEd7y
 CCcZJ9D4+0nQ2uOLLx++5Tr6spPnK/+PxvVCca9pvQ0vZ9ShThe/uiOmUa0u8Tr4lsPD3f1JlHL
 h40fmj4VqCV/3ZOG1fR+Z3NCwZGKgbr97Gl0bD7MUHr/xbP2WGqOOdGgb12Vq6EWBgMGOHTIbuY
 Jjsh8cW5g6NcpGP54Zg==
X-Proofpoint-GUID: xf5jQdk3BUEUqeSlQQPgA38R2nQ0bSbD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 suspectscore=0 bulkscore=0 spamscore=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170039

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

The byte-cntr read operation is integrated with the file node tmc_etr,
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
The series is tested on QCOM Lemans/Hamoa/Purwa with CONFIG_PROVE_LOCKING,
CONFIG_PROVE_RAW_LOCK_NESTING and CONFIG_DEBUG_ATOMIC_SLEEP enabled, and
no kernel warning was reported.

byte-cntr functional test, via sysfs and /dev/tmc_etrX with etm0 as the
source and a 32 MiB ETR buffer (17 test cases, 65 checks passed, the
reserved and CATU buffer mode cases skipped as the ETR has neither
mode):
- streaming the trace data across buffer switches without a data
  overwrite, and the drain of the last buffer once the trace is stopped
- the generic read of a stopped trace with irq_enabled set
- mutual exclusion of the byte-cntr and the generic read sessions, also
  once the trace is stopped, and the trace can't be restarted while a
  byte-cntr session is open
- irq_enabled is refused while the byte-cntr is armed or a session is
  open
- a blocked reader is terminated by a signal
- a sysfs enable while the sink is used by perf doesn't arm the
  byte-cntr
- open/close and trace restart stress
- the bind/unbind attributes of the CTCU driver are suppressed, rmmod is
  refused while a session is open or the trace path is enabled,
  rmmod/modprobe racing with open/close of the ETR, and module reload

byte-cntr stress test (1 hour, etm7 as the source with the kernel
excluded, a 32 MiB ETR buffer, cpuidle states 0-2 disabled on all CPUs,
with the fix [1]:
- concurrent workers with random timing: two byte-cntr readers with
  random lifetimes and read sizes, open/close of the ETR, trace
  enable/disable, irq_enabled toggles, readers stopped/continued and
  terminated by signals, buffer mode changes, and perf sessions using
  the same ETR as the sink
- about 12.5 GB of trace data was read with 8126 byte-cntr interrupts,
  sysfs and perf took turns on the sink for the whole run, no reader
  hung, no kernel warning or memory leak in the CoreSight code was
  reported, and the byte-cntr worked normally after the run

[1] - https://lore.kernel.org/all/20261217-fix-tmc-random-crash-issue-v1-0-72d43527fa98@oss.qualcomm.com/

---
Changes in v27 - addressing Sashiko comments
1. coresight: tmc: add a function to switch the ETR to a free etr_buf:
   - Return the sysfs_buf read with the lock held in
     tmc_etr_get_sysfs_buffer(), as the byte-cntr switches it.
2. coresight: ctcu: enable byte-cntr for TMC ETR devices:
   - Count the byte-cntr interrupts up to a full etr_buf only, so the
     count can't overflow while no reader switches the etr_buf, and wake
     up the reader only once the etr_buf is almost full.
   - Don't start the byte-cntr for a buffer_size below 1 MiB, which
     would raise the interrupt too often, the generic read is used then.
     Read the buffer_size once, it can be written at any time. Document
     the minimum buffer_size in the ABI of irq_enabled.
   - Only reset the byte-cntr register on a failed read session setup
     when the CTCU is powered, a generic read may have kept the sink
     enabled when the path was disabled.
   - Handle the failure of tmc_create_etr_buf_list() in place instead of
     with a goto mixed with scoped_guard().
   - Read enable, reading and irq_enabled with READ_ONCE() where they
     are read without the lock.
- Link to v26: https://lore.kernel.org/r/20261216-enable-byte-cntr-for-ctcu-v26-0-56c63b2edb47@oss.qualcomm.com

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

 .../ABI/testing/sysfs-bus-coresight-devices-ctcu   |  15 +
 .../bindings/arm/qcom,coresight-ctcu.yaml          |  11 +
 arch/arm64/boot/dts/qcom/lemans.dtsi               |   3 +
 drivers/hwtracing/coresight/Makefile               |   2 +-
 drivers/hwtracing/coresight/coresight-core.c       |  27 ++
 .../hwtracing/coresight/coresight-ctcu-byte-cntr.c | 539 +++++++++++++++++++++
 drivers/hwtracing/coresight/coresight-ctcu-core.c  | 197 +++++++-
 drivers/hwtracing/coresight/coresight-ctcu.h       |  99 +++-
 drivers/hwtracing/coresight/coresight-priv.h       |   2 +
 drivers/hwtracing/coresight/coresight-tmc-core.c   |  55 +--
 drivers/hwtracing/coresight/coresight-tmc-etr.c    | 445 ++++++++++++++++-
 drivers/hwtracing/coresight/coresight-tmc.h        |  47 ++
 12 files changed, 1363 insertions(+), 79 deletions(-)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20260309-enable-byte-cntr-for-ctcu-ff86e6198b7f

Best regards,
-- 
Jie Gan <jie.gan@oss.qualcomm.com>

