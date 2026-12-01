Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796136178;
	b=KvHtEY2Q2EOZGBOq6Ph9/pFOHg9O7QCX2hW00lU1GqTU4zsMP/BNuI/oeanfSzUSA+3+
	 kgr4FYR5r4Vjbu+WoTLH4+G6cLhRw2uJRqH0zpX2SGKNeZxXjKKBA5sDrlmIDx085+eR5
	 +qRwo3159pe2G2iLM07PZ0ritrzkGHl9l0Qh+9/o6JpTWvllIzjiSKOmlkU6nrnsm7MUY
	 VSLOjuewkud9ZxO9AFAs5jSiKHoKTy8RVkvCf41yfjXvW2fJDQ4UmWAvlkYyb5Oug39MB
	 4GdCEMVInWlY9e7RxNImwxXcSHe7stjbPcoTSD0Td2gyF5puQi6maX0zoZRchKZ/PbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136178;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5+fJ6IZWI3qlmvBsh++Z4N4GKKeK14biWW7+pxtRP8Y=;
	b=sf0BIj8zS21MRcn2OiikT7kVQUxDKZkxvyPL/aKNJzSAMrmOM9mHmhOoEMD91WsvjEHJ
	 96bqNKD/49nALs2Vsk64fgkUQQS6cm3VHb1W2KL8eFxtyhG0ALWF6VKtKMMuJW6CFkG0n
	 WLYiD+6aIFIEiQH8OEnO0mDOiZJ3z3AroEIz+nrsKB5LWNG/769MXtjrxJGi2ulDXR/AD
	 OaenrVvFda0NJPi3W1xfY2eyRdlUmA1U4g5QthNoERt4/r/8SDhlJj0rBopyeV8R7XgNo
	 aG7NIN+ESYLolE/W+FKGFoepfgUuiK+Bgshmfg59pkRy8RzNDgbc8eelNkZh7xmZ5pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YaH64zhl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QHA8an8K;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A02F1606A322
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 14:42:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A02F1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YaH64zhl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QHA8an8K
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D1kbw1301750
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 14:42:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5+fJ6IZWI3qlmvBsh++Z4N4GKKeK14biWW7+pxtRP8Y=; b=YaH64zhlaZ5L1VBZ
	2N8bjWIIkoaZx0J5tIHY2CZGIZP2NGKMOSs8e/cWquawLyLbuZvec1eyshnQC6II
	apxA5xKH1+W0fN1fQFzJBTrir36nJRLmiV3Kd2D3w2Xjg0DHxeJLU2SUEI3AO6is
	2ERTsGiqZyVjyiQZAJDS5gDIIslX3OvB8Ch8NyP+5Vk0IVYgR8KmKVItcCCyAhQ0
	To8ZyBDG1c/Gc3gdNmwYzQNdj9LAJNjtZDJPcPOxrM2JTwImxmCV/9R8bhmCo6N2
	jfvndiV5+1ZFEo1ndNKEOaPFXXg8/sXPOeDhwbAIDVboSeJCYbwrEpVrZ/apWmJS
	lrOtuQ==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sa21wen-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 14:42:56 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7cc081f3066so441681137.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 06:42:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796136175; x=1796740975; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5+fJ6IZWI3qlmvBsh++Z4N4GKKeK14biWW7+pxtRP8Y=;
        b=QHA8an8KlpfaN1qZF0WZir6CC3fCAFWVQaKOpeGJGe6/uRhOx/WM2A1JzfCh5zrk4c
         /6p7kLKisTlxKoWWoxX7tTKx/LELKZMplbdtPF1M8gIetIDogkDqLfV/M9UV8iifIHFK
         MWbyi+rSaDSCX3Hclp3AOttpES51XeuDHJLbziRXBmQsBxVbK6+/6m8P+5SwpOGQxlbU
         zWTQ+POxaOpL4Q8JP/V06EbFLJY4iAOlnNW6yqWx/6AkagvvUDcJaJjsEGwHMXAPakNQ
         +r0QMjDNA2/zBIZsH5F026JqUBLCzKlY93xtKs1FkNZqWRV9liv8ZyIn3eOD+ntwQ+qs
         eNHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796136175; x=1796740975;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5+fJ6IZWI3qlmvBsh++Z4N4GKKeK14biWW7+pxtRP8Y=;
        b=pyJNrbvgrpPAORPTpwPyMJPvemxA3aIazUQkfjdjutbPJqSAhqZMfsTMfUTMvO6Rva
         6gWjd9ulEaWIYektKUCYsGWBOH4ERpMUG6eW0FqJ+fcKo3beFSEGIk6Ovgi5SFCeN1sD
         tyGXa3lm8hMs1zk2uA9vuiVT0EoIAvCmEYDaOtuAW4pyA7ZtZCidAZuh7Mh1IMeMFHPD
         Chby9XJDLy+pVDmv2ifmUU542H6XUvhGV3X9sdTtGZ3/nFclGr390ouQh11gB+K18lJs
         6A6BrtvnOMNWJCBhtp0dLQfzZRJ0vwyEEltOe7cMQyOti8QdoM94RgCVtSDfx/9COamC
         fElQ==
X-Forwarded-Encrypted: i=1; AL+hErGk3vWObLYp8h0Bt/+MUfooylxo6HX6+LIUawpC8wTx00Uh+rvuoKJ8lquo4pWbtRP3U32Kp6mUB5z6cj4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Oo8fGmSpHO8EUhg8Dk4fjkbNhYH+CHQgo9Z0yWpfzgKkbI0BP
	NMdYTQlt2eixF/upHobCcooRvDJutwfakWPQ6RxdXCV5sDJ9fA7p9HJKQK6wrmPlyJwQxeUN4/m
	Ke7xN61mk3otHAkOdsxLhUD9vNmGihg3Wne6MpDiN7qrO1uGxN1RzsJudtGm62NusLtg=
X-Gm-Gg: AZFdTZfu0uJPU0/cWyVYq0B6scZVTimpuzmsLQxrCA1jlczTxDBIQQiMUCfqAdpRv9n
	AfIJ8/ApsY7a9Z8ps2oHAsv/TDsIUZMbrnpdJWWfnqCzdzUo8JVH90oeRrZKD3JPJ01PhSirQZv
	YzBL3fkhQMY63ll4PJsRS8A7JmJ0S5NwgqZQM6JoJkaiHMhRKMG1fjEUkhFXiTiQhVxm9qNvH5a
	p5LQG6dbKEa/OLlfIHnaTsEYzG7Az9Awe9SYVeVFFS5blw2Uwk2BaTcwVvZK2W8UdmT/bf5uafj
	1gNeMDa/VFqG/rECXxIx0SOFO3M3xqcjMj8DJtUMi+NQ/C0SyJPiGCsT0Bq4ktYN+q+1Sw1c6Ew
	Pbdphpa8zNGJeaJw0JFTA5LoB4OAONMMx7+uLadk7Lh6B7+8au5D4mhyh6gJZYzDTxuMnjg==
X-Received: by 2002:a05:6122:680f:20b0:5ec:b145:889a with SMTP id 71dfb90a1353d-5ee8aebba7amr29419500e0c.3.1796136175437;
        Tue, 01 Dec 2026 06:42:55 -0800 (PST)
X-Received: by 2002:a05:6122:680f:20b0:5ec:b145:889a with SMTP id 71dfb90a1353d-5ee8aebba7amr29419438e0c.3.1796136174884;
        Tue, 01 Dec 2026 06:42:54 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aeca720sm1256769466b.53.2026.12.01.06.42.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 06:42:54 -0800 (PST)
Message-ID: <681a27ed-049e-4cf5-8849-f58b65847350@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 15:42:52 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/4] arm64: dts: qcom: x1-hp-omnibook-x14: Power the DMICs
 from MIC BIAS1
To: birk.skyum@pm.me, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261201-qcom-x1-laptop-audio-v1-0-d0b2b8b3a38d@pm.me>
 <20261201-qcom-x1-laptop-audio-v1-1-d0b2b8b3a38d@pm.me>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-qcom-x1-laptop-audio-v1-1-d0b2b8b3a38d@pm.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=A8/5rKWG c=1 sm=1 tr=0 ts=6b0edcf0 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=4D2lhHKJ74nvPxsrDXIA:9 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-GUID: n0GkZwmgw5zkz01r4q7mhsdgRCR-7_HW
X-Proofpoint-ORIG-GUID: n0GkZwmgw5zkz01r4q7mhsdgRCR-7_HW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1OCBTYWx0ZWRfXxdBWOp8x3U0p
 IPn4WRt5/OVh/nZNT9Bn6GE3YheMUi33dD7Al0n9dbJNXquc50mCqs8OP8pKk0cjo1JbW9TaKna
 SSVAA6BL0uYis9VYJeVQ8MTjSOs1bMo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1OCBTYWx0ZWRfX3cnMtqQt/z7u
 DHBJ0mKZyCqMrNJ82VAVKTp25Vt8a0ApqIcFQqVIqJYxXQDr2lC6VpTU49Y2T7I5aGrhLhuoere
 y1U3tiiNW0lSRqgSBN2o5qNZmI5IirLpCalmNei8oGJY0WA9ssSczeAPebzzszZg00MlcTIigRB
 SKvAdynMaa1xCnS4PVezYfK1vpIZtCefTs0/p1vPd0gHtF0AnEx7hX1w5UNOFqoNU5w/0+6p7r7
 EX68Ad6NPaJsdrieTD664086tcfZbuc3vCytiyN6QVZRbCUIuLqdrM3M5a4WWHucgCaICllea2X
 5VosAYTD/ZdIkRktts6t6wDZ+mF22bKMvt4EjyMkUfQuWrpc8pFjWDGGnaxC2/pcN9txjAGXGO3
 xmTCDDYyXhkGj2/OHnJHinEEF9xD50sAbz3C2iISorgGzVMnK4gLYGG7bun+ANtN+9VZPMjnl9Q
 6mrv/A0eB070JBs73qA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 priorityscore=1501 bulkscore=0 spamscore=0
 malwarescore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010058

On 12/1/26 12:36 PM, Birk Skyum via B4 Relay wrote:
> From: Birk Skyum <birk.skyum@pm.me>
> 
> The OmniBook X 14's two internal microphones are on VA DMIC0 and
> DMIC1 and are powered by the WCD938x's MIC BIAS1, but the tree routes
> DMIC0/1 to MIC BIAS3, as the CRD's does. DAPM then turns on the wrong
> bias when the microphones are captured, so they stay unpowered and
> record digital silence.
> 
> Route VA DMIC0 and DMIC1 to MIC BIAS1 and VA MIC BIAS1. With this, the
> microphones record speech through the laptop's UCM profile with no
> workaround, and MIC BIAS3 stays off.
> 
> Signed-off-by: Birk Skyum <birk.skyum@pm.me>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
