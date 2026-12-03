Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796320475;
	b=ekL4kWGcKohjp/MSO3NXB52UOik5yyZvxb/ip0zseOWofbMsUcZ0Y6g1oduhEMprnxAv
	 /p/0/agvdsVUIQPIuusEey8GdvmpMy7OXAs6JvyjfkekJb7Vw7vigVJf7MY0oarOTLjvi
	 8iuZU6PCZpj42LGiOsy/8rI+H+DmWCleOrSiq4Wn2WsqJdiUPrlMqYxItufkqOGBwVN7r
	 uPkXWszKtpS8SM23Hf+CMN1WYKBBkv1jLCgKvUBZ6WcFc/5torTJCPLs52uJsry5JL9Wb
	 vsb6bMfHQU4OyH/ipdbBGlc4WMK/P7dG4AH5I0sWxMYwx5G/fD3mNJehKVmXEkBBXKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796320475;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2g0j8nq1irdIsjtFO5Sx2wXC+i4uET3GonIkSBhcMPk=;
	b=Vgwj5OoJjfY1193p58xNKb99ugLi3/ndJElrtCzsEyUytPLRoeOWjJ0XmvkI2YvDb++N
	 j3VS+hWoc8KTvXDJmU3sGsoaW2tp1OJToMriGL5m1Z3h2SoYsqYd0HuMov4iFruhN4KO4
	 vuQGa5xBK42gOPLl8ABCxmVfbIa8mQWZW09DXHho0Q/wOyhFGJp5giXkUags7UgwJlxu8
	 DX+5FKdHGbVYYKknguYtlRUJE0I9XdHWYXfFU7fPzl1hlR/QQIeugZz8SQxdkVpwQM4oz
	 qIr0gTYdP+XosZdYerO9HiLsTXvn1L/uZV5XGvgpinVkYXIGJgJV0Bb0Cg2BS3D7HmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bhfezbor;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QO5DXdp4;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A825606A32D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 17:54:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A825606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bhfezbor;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QO5DXdp4
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3FmePa2625383
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 17:54:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2g0j8nq1irdIsjtFO5Sx2wXC+i4uET3GonIkSBhcMPk=; b=bhfezborr4ItBNkn
	PLRZyrton3VR1cXhhxfOMKngi2Q98WfVztX75NUyxuJuubq2xiKKqE15K0WToNxP
	s7mpRu+fHCm4mu2nLPmq02HcVXC3H/0JvUASrjUJnby+7twKegbbUh0xYUmTgWy9
	LSzUBZ0ZWgp37Derf9rjpTFYRu5NxnldJpbVcyF49aM8NSix8bf2+tocqcMYZHof
	q6SAM453RDhbzX1cyucFYZuteyuEXaUp+sX/PQqdICOoOg0GWJNHMMYjlVj8sXiN
	nFCmjjXcCchMXJnynxgkV1U2lkFOfCsvxyhtyS742T5E299JblsOz7JtAyBDAct5
	h4nDJA==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3f2aver-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 17:54:34 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-386177b0516so11069659eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 09:54:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796320474; x=1796925274; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2g0j8nq1irdIsjtFO5Sx2wXC+i4uET3GonIkSBhcMPk=;
        b=QO5DXdp4XNJqIOxwpdHsN5nm8ufnQ1z4+XLGWgPfv8UH3cHRwlFhW1a152EF62JBwE
         7c0QdIN0T6Syw4MfykKpFMsjc+h/3zKGUG51OHaTkmJYD5moDygAK+aabmeFPGE2AfSs
         FKp1Orh+R8yoYiI1GBRWI2km6c3n/IWnPnWNLWAjAvkkICFT84EH19pWmu+DMBByQkMP
         m8PrR88XKO+wmNO2dyFM7+8azCXWPUgv2muANVYsCTvdlIwZBnMRLsO7CuQOqZcQ7YCF
         BD9R0EuqLKzxg4BZ5ZT4aItBdGttDzx30/NzXL3+d0PYL7BRvVR/flN6e32L65QtBgjb
         KF8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796320474; x=1796925274;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2g0j8nq1irdIsjtFO5Sx2wXC+i4uET3GonIkSBhcMPk=;
        b=CEbqKg3oF9zph62xzBWo++znm984RIhPOI5FS3FJ/Bejhb32xmJDVqF8cBCwfj5EBP
         Pd8PdTxukMegpbhGEB/zBs9a2uKclCMalPgQvEqY9KhCEK8jZLs2ThXS46hZwZP1JWis
         4XAMxhgU3dQGQ7aP7sX1WAZQWH6Gx3NrQWRClb5y1fwUQx92qsREs6FF75ySYtfDk1iv
         FVhXpHyOR/ua7OJtusm2Y1Ay+v6OCJiSkd7Y7tyfpzcRo9yDIwstCgvuC8nPEczqL7Qn
         20cpR6XFq43gh0upa8gTzQAdLfGLDR5RJFoz3UfpJehHUb1TOSAi/Ilp5hScjD5BGmSU
         SsWw==
X-Forwarded-Encrypted: i=1; AL+hErGROY4zqoIDchIPKVWfohe2ZiweNhMTmBLhY0unA2UaZiKImnZeqUFDti/g4scDI9c9qDDAK6DwwVU232M=@vger.kernel.org
X-Gm-Message-State: APuU4Z+GWsJGMbEUPp2VeyTV0UzKUIWWBMLi+yWVBJdj6Iwg2NAIWM+0
	li8yen7Tj6Ghmkw9SyJlWBCUsVwaGCNghLcXdGa1z1NxmaijP2UFIXtLEsKb0c8mD3m2c8wa1Ac
	5R3o3knIqwEUT8Ar/BxbDk5q1b5pa+vHVQBFsHiZ/VNhWs7PkvwN1NqMz/1jX5+pYpnw=
X-Gm-Gg: AZFdTZf3oj2w9o3fZPKdwI4jfOQQzEZPv/Fz4sABnOz5Z4P2EkZRWpLM/3wt6QPKfK3
	raRKfwIosGaxl0Oo/B3UK0W6lhPMuP/iDKc6HpIuK1k6FG2e1ty4orufFO+j9Y97V1WLumVfYXA
	zAF2/iUyhkQxp00VRbkNykAidJukewyOUbj8uNyGPhbnqPF/YoiWa16Ln08CNgyMPOIlOKIJoPr
	Yv91uF7cupu5OvhuLzF8cukT3oGDFtAVmcnOq4TYOKEBRX4lSEN9x07sby6B4iKA7HPVjjs2HeH
	vDYbkkOG1ctA778L3wpJpzFUF5CXflXtJnwlPl2SNm4/kSL6j8e/fRdaekAVRcuuKSNOlUxZKgN
	hyn2HcqL014zGhwjiPYG2HT6tkQm5A6MH/ZJeRwoj+dqWkPDmz5TofbpndfdJz3DlbmQ=
X-Received: by 2002:a05:7300:cf84:b0:386:ebc5:3dfe with SMTP id 5a478bee46e88-386ebc53ea7mr20942825eec.22.1796320473836;
        Thu, 03 Dec 2026 09:54:33 -0800 (PST)
X-Received: by 2002:a05:7300:cf84:b0:386:ebc5:3dfe with SMTP id 5a478bee46e88-386ebc53ea7mr20942799eec.22.1796320473150;
        Thu, 03 Dec 2026 09:54:33 -0800 (PST)
Received: from localhost ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386aa203267sm90552149eec.0.2026.12.03.09.54.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 09:54:32 -0800 (PST)
From: Sarath Ganapathiraju <sarath.ganapathiraju@oss.qualcomm.com>
To: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-clk@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, prasad.kumpatla@oss.qualcomm.com,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Subject: Re: [PATCH v15 2/2] clk: qcom: Add LPASS VA CSR heartbeat pulse clock
Date: Thu,  3 Dec 2026 23:24:30 +0530
Message-Id: <20261203175430.2640854-1-sarath.ganapathiraju@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <6ebd7ef7-beac-49e5-b24f-0ea1d6a2baf8@oss.qualcomm.com>
References: <20261130-master-v15-0-274a1526c9d8@oss.qualcomm.com> <20261130-master-v15-2-274a1526c9d8@oss.qualcomm.com> <6ebd7ef7-beac-49e5-b24f-0ea1d6a2baf8@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA3MSBTYWx0ZWRfX9wCsGfwhZvxo
 aoDY2K/3fSHhGJWUgHeFngoUrAsTH8TJLEv2Galv7/UK/ePzqlzcZvnrLfl9wAUAsfU7XxpJJMf
 y4Q8hd8zyhLt3l9JvdfAV9RAp/my+OVFvGgKdLl3UBnj+vhOeOKUxRZgFCp0Hd9R+j4nBX+ybkj
 UmFotJ2zc3oEeCTwy7n1gq1kWbFAblkzFGSYnOFXjvGZRbvenK5t1CkD4wocXsPSiSq0EgeT5O/
 t+NfK9WSZXzwV2ZKeWTtyD44wGAynGJEUIjCEksjKcaRhgDH8WzpEC9U9DJ41Z3xcBb6qOQYBd9
 jCw0fyeGEAg5oAIoWwfMwG+L0RrlnshXR6m7uT+QC3dnhg4EC7Hynb51gbLmYeuZKq2hx4zsLR8
 QVv5X/7yNggYENoZ+hHMr5twk/ZrYAIVHTb71F47MqNWwI+7iAIBr5kp4SUYRlOyToNemu6cfrL
 g1rgnZnG+MkQXiIjWgg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA3MSBTYWx0ZWRfXyIF6SKrQ/CKj
 s8XRaS0WTffMiSdXgHyApeQZz+dyUqx+c1BDGytmH3yhiSs0lZfeUZ1y2U5SJHlYkH9wtNJKINi
 UfZjZy90dRWx2iDPazCAQDOsoZIUOwk=
X-Proofpoint-ORIG-GUID: fL-1q1B-x5sP5hsgkasaAdLj_pPstg1i
X-Proofpoint-GUID: fL-1q1B-x5sP5hsgkasaAdLj_pPstg1i
X-Authority-Analysis: v=2.4 cv=QYPzLcbv c=1 sm=1 tr=0 ts=6b11acda cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=idjqLwiCjBA9pFW0ahoA:9 a=QEXdDO2ut3YA:10 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 phishscore=0 clxscore=1015
 impostorscore=0 malwarescore=0 adultscore=0 bulkscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030071

On Wed, Dec 02, 2026 at 07:13:49AM +0000, Srinivas Kandagatla wrote:
> s/lpass_heartbeat_pulse/lpass-heartbeat-pulse

Thanks, I will rename the registered clock to lpass-heartbeat-pulse in
the next revision.

> Pl get the data here.
> data = of_device_get_match_data(dev);
> you should never have this error because your dirver will never be
> probed without the matching compatiblity.

I will move the match-data lookup after allocation and drop the
unreachable missing match-data error path.

> may be just add err label here and goto from the two err cases.

I will use a shared error path for the runtime PM put after
pm_runtime_resume_and_get().

Thanks,
Sarath
