Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869155;
	b=h0FPSRIskif+ETXfQ3DV0mEoZASWkmDwFVc1Mw2d8skAKMfE6+gDeSBwBAcMUSPF96YG
	 kGRxwt5C3+Nx39TSOPgpdBZVeKVgzh+3qGF44jtTusbgYiPklE0hjdC/soMFp5TW4mizP
	 x4wZWSwuPxBYI57Pw6nvQLBmuA8SsUL4wxMlg+5QlmVXRzxP80OTweyQsycpoyTmDhbMJ
	 npKQCx7M+n5+FU2R0OVWmjy3Aku3QaAJrlBhGsXrQ7ipMcCLwbBPK/TnaEOxrF+jTbhew
	 wmoHmsUezuhz4gVpWEW6cCRuxi77caP7utGWRWHR64npSzAcIQs+DT08VmVme7Gjqrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869155;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:In-Reply-To:References:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=dnTfJC5XEqfc3T1R90W7ZvGd59yng8+kdSX5FNJde6w=;
	b=B9JwjjJx1tv6h9Ox275gG5YUXoYc0ITOMFxLsaf+Y+Y8uAPCDJdYO+HRXY0kxArnnZfT
	 glNRTxvEg1UIsOYLWVcExPs6VYDZUwytDIiIzwL9V4aE6tkPZti4dI8DbfKp1HQHVFxmH
	 3D7cigWhmcuqOJQbt9/Afo03MsZhktaLHZ/ljuBx9rFXcvOn54zwsF3YTNxPKpLBCLQAQ
	 mSq5Qtss2471bl/3DotqoJlMAZ75s8DXuaDkFa18E2ArP7RLrmR3s0vKIV2EUznGOk7kX
	 U5DcfW44CVTWr4lD1CG6gEs2v73C8HZ3vebWIGDzCnEs8VOFVnkYafkPLy3KVlWEcGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=G5O9Hxkl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VXNg0KMd;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77D93606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 16:05:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77D93606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=G5O9Hxkl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VXNg0KMd
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLFRFqG1821679
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 16:05:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dnTfJC5XEqfc3T1R90W7ZvGd59yng8+kdSX5FNJde6w=; b=G5O9Hxklb/3PNTa2
	oEzxXr8VYy83SPlZQ4v82czdL7LBmlQ9jTiRw6UDwtI/CT4GxF9Y895bYAA0Mblh
	uRqJgi2qBQEFXl3IqMNpbaDNF6XmfcnszsQTnaV/rmIHyfv0Zpn31AvB3ew5FbCG
	aajbMWqACG3em/MQGLNxfFSo+pnf1uzeEE1XH+gmtr1/FlM1rX9ODc2VrW/2cksp
	UpxymqXlsRKtsnn0rn749Vk67E+MxcPzJOH4Zu9GDetoeJF4yxP8V8baVlSNMddw
	x2BTJah9jbDfYtgcffeuG8ZOXylXNfYC7LVsTunWhsEXr8egOI5+xjeWbpndhjS7
	lfKAaA==
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com [209.85.128.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq63pga78-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 16:05:54 +0000 (GMT)
Received: by mail-yw1-f199.google.com with SMTP id 00721157ae682-8b9128f4089so2007907b3.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 08:05:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797869154; x=1798473954; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dnTfJC5XEqfc3T1R90W7ZvGd59yng8+kdSX5FNJde6w=;
        b=VXNg0KMdM1rEfqZlJAxuEr+ECSxao9+bphlzdvkpMnn3bMGLi/3wnOtoPR+xzXCfkk
         pqbwpnBHW7izg102uX/UVtI7gWl1rpW4JUvRERQuqGlsE1Wvo8EBbPtWhqGiLcbrBhZT
         wxNXVsr1EJOUaNje/aWKu0z+U70nNAEUOLSe0MPEDvRrdiA9Ot/rDbzzq4YOaGZidGnz
         4G8LojxnlJ87xgw6j702W2SJPtwhVfQsk59NjPYKZXqmhqMXCw/4tJVuKk7OhRvGgnRq
         v66JOX2wpSy3kwY8ROE4r5VPZep9cXAh++hQDN6lXcJYVSJPuA7RcWXDpNGncKbulkge
         LCIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797869154; x=1798473954;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dnTfJC5XEqfc3T1R90W7ZvGd59yng8+kdSX5FNJde6w=;
        b=CWx7FdCLxloj4OFFIZ4OOz7lw0Kzve07kNJTiakJLJlaHc1Y2g75NWFRBvzFR8CNf9
         J3BskCW3rK34V2sYKXDY+su1bLVElOP5k1O2bEtpStRkl4GLk3pJ9yza8bYzDyjRvT95
         k8D4OKAs5I1ZMLp8VeV8zUk0LkLpMl6QM4XXi7fu/yfjC74L4Y2Dh5/OFqSlDfKEiPh+
         tQM04k998XH6kONrK9iAhBgCsNTNqexhZ+ojDWKDl+PlLv4w168auQb+GgVhvf8WvcAh
         I2cZ3TCaNGWUJg8x/Y9daWqoBMEHmGqpGL8k0l5W3hDlvtQzkV54ouXNQLbRb8OxdP8U
         L+WA==
X-Forwarded-Encrypted: i=1; AL+hErElVpkeQZtRcYoycrAJKfszCAzKuTxAuVZZDp8/0e9Ip+Cgq885c7NcJ/ynTQy05jk5/MElO6HUQ7dsnXU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHo2MPnv/khs6pkxOS7EWa3abfcdpcOAIqf+x+v8o8vjMTUJCaA
	7wGWaJ4CGQPCCf9JacMr1L+1dzRQSioj2SWaE4C6T5wIfiT9XG6HkFviavVEgQNC34ayNgpbVWh
	d0Af3Psd+R01OiTI7rooN7ffUjyx70X4CElljjhdWuFBCK8ctcmpG+8lh/QJbEqtquRs=
X-Gm-Gg: AZFdTZer0NB8D2NOcZvKnp6evTnZ8nO+pzrjxpVTl4gnk2zp3LeS9uA11kSDtSEBeFz
	whxn133ct61SeTxzdiz3VSEFgf2vTPA6ZEnqBEHNU+sS5bsRYYSu17h8yf2sI3bvDrDZB7dhXgE
	8NsB33J3nQuZJ6753B9wATT5dqfAQZf/K3DqkjUt7HWn6ePetdhetJKAvvvZ59hz3LfWVpHViMS
	G9YHV7DprMWfb8rmk+vrKQSkLH+hLiogo+XE+oiJLmwfVk7QqNU8LTA60kuGXlaA6bl/W7PvAX/
	er9IBWY7wPdPi2lw4uyWpw3oNQAzht7urI+KdLMnZiG/2lkWTRLzktFNL6mOrPUShsUXSbxR9PY
	g3MOUOK9BtiTvtG7RJYc93tIk/MuJF0lVMxCUkmwfMdhcBEZY6/tTrcRA1ySsD1beQ2X2mtfAy9
	KY83QLmUJ1vUOJYjtG5w4+JB4pmsyJIvu6YKl9LRxB1XIdfk+TwgD9Sl8=
X-Received: by 2002:a05:690c:300b:b0:8b4:cc06:286b with SMTP id 00721157ae682-8b911a54da6mr1510927b3.21.1797869153668;
        Mon, 21 Dec 2026 08:05:53 -0800 (PST)
X-Received: by 2002:a05:690c:300b:b0:8b4:cc06:286b with SMTP id 00721157ae682-8b911a54da6mr1510717b3.21.1797869152774;
        Mon, 21 Dec 2026 08:05:52 -0800 (PST)
Received: from x2e.localdomain (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8eea7dddbsm27641537b3.22.2026.12.21.08.05.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:05:52 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Deepti Jaggi <deepti.jaggi@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: nord: add the missing CRYPTO0 stream ID
In-Reply-To: <ayjQXbWGSF0i1vPW@QCOM-aGQu4IUr3Y>
References: <179774152738.10793.9216951725057115256@oss.qualcomm.com>
 <ayjQXbWGSF0i1vPW@QCOM-aGQu4IUr3Y>
Date: Mon, 21 Dec 2026 16:05:50 -0000
Message-ID: <179786915085.75427.12696942905916941345@oss.qualcomm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Authority-Analysis: v=2.4 cv=Su0Fe/O0 c=1 sm=1 tr=0 ts=6b294e62 cx=c_pps
 a=72HoHk1woDtn7btP4rdmlg==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=spmqdxU-nbj4aHTEboIA:9 a=QEXdDO2ut3YA:10 a=kA6IBgd4cpdPkAWqgNAz:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzOSBTYWx0ZWRfX8FEES5dSJ8ju
 08OaxnrnRc7+qcEtpTaM0eeES8sXoawOoKfO975xLz+FhxOI97q0980f9aEzA2RbWsRyBArplnq
 ncEdweYUvz8D45eFdSNPsBFn5OLfHb4=
X-Proofpoint-GUID: iYOhaq9FGQz2ehWedCg6ynkToF4OTrpd
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzOSBTYWx0ZWRfX0sX3eHEzTeTh
 ZwMgNYVgMg9PW8XLBNwiv78XMmi4qh+aYSCr/42/unV1I2uOaDpj3BBUYiyzp/z6QZrS196QERV
 dwvDpiY/qjXa+dDhIR8NVF5E+SiikAfTABUMBzcWLqQfGvl2h8FIgfgj3bjE8XwGfzsCp91Df71
 iyOJV1fwdNy+1CIYsg671/APTcVW3nVPCe6zt6pECtMveZ/7zjWksSAPwCFInjVSRbFSEEnInsO
 qeYcufcJqL9o7D1Qnd0eotIaEM4MNf3+dqhaY/pQQE8TaK4kmDTeg46WBdRGS07run7wllEaNOG
 Zb9p6Q6ulpUIaJvYZAsUh0Aq0gtoFr/xZYgLp3ySw5xQwo7uMvhXuD5I+5srhbJihOV96xeUPTQ
 2GJGLsfvB32Cx5OLtJTTSrWVN8szVtwG28VXFpCwp3kl73cpyBDLTaJee7UJ44iUeXk/bVGupw0
 KKos7DAQMmS25OJEl3g==
X-Proofpoint-ORIG-GUID: iYOhaq9FGQz2ehWedCg6ynkToF4OTrpd
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 phishscore=0 suspectscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 bulkscore=0 impostorscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210039

On Sun, Dec 21, 2026 at 03:08:13PM +0800, Shawn Guo wrote:
> What is the setup this reset is seen? I would like to reproduce it.

Nord Ride embedded on next-20261218, with both meta-qcom and meta_9_4
firmware. Enable crypto and cryptobam in the board dts, build QCE as a
module and reload it with the algorithms registered:

  rmmod qcrypto
  modprobe qcrypto do_register_algos=1

The self-tests push the first request through the engine and the board
resets right there. With 0x1681 added they pass.

Tyler
