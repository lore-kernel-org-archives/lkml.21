Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796636057;
	b=VJgj2Y7ZQahVaLwO4yy0guTVq3lmjWkEUBY2e/HlrsvCiLPvMjQYa3owAorm+eX+J08a
	 mGxkhFXiy+fw4KM7T5F8i9dGItqotJzERKFibiTkdvh6EgHM85kZlER4wCH16ITVc3bAs
	 fHnhTIQOZTRHVaI6/oZV0NuPuxSt7lerieVHeuHvrTmBWwc1LggUrAWZCKu4BbZUioluu
	 LigolB3YkPanwzkqQJrayA89xeOhcg9SecKJU8aFeV0/EMtVtKYmphY2Fb58RNViUA8z/
	 RYG4oZ7JCtEOYWTF5nQhSpv4QIGsHtVQUQBEEdOWjOXjrKkfgtSHoFpBINrdU5RcS/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796636057;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dZTEXQ3wQisdPlHxngerIsTABBqdEM3kPoyIbIrjR3s=;
	b=DsNerY98DI7CLJpl/vRHsW8uyQvbnsCtE0LiiEV7ZEDFMlB7v4eWnT9wC/hCjlMBhrEt
	 Mqh39n8bEmRuAP9g5c8+5IEtp23ZeFuawVREkjdmUB1CZqktZee2RQO9ynVwbcj1BD+2I
	 rYSuh1ZDamKMJYS9CA6g2ocXIKwXL91MiGsu6OuA4XScOou0WX9myiDsUkBmZn6FB+3pC
	 mV7vmaIpziPFFP76RFeuOJB5zIBXtx+G8cELJ92lSyHUyQTSjvrRZ9ulg0w56If20aiet
	 I5FTMTHx3m6oHszTIcW5yUOpDw09fn0AyVC+qGtGNgs2K7IXH5ufA55f/Z1bFEX6S7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QweSkLmP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dOVNAJSk;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59060606A686
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 09:34:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59060606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QweSkLmP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dOVNAJSk
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76jtcG1900655
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 09:34:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=dZTEXQ3wQisdPlHxngerIs
	TABBqdEM3kPoyIbIrjR3s=; b=QweSkLmPVWuCzsQFSurMiWjpccS+u0s+Qwbl4n
	aZgSrDqUjk/Gfx7BCMh/QeO9qt9J6T9TAnN3yLgQL7Z73fkAa5HPuVA8PmcbApaL
	EW6aaJes5rjH6yKFb4M9pz8JQxnN3YUXyp5gS2PlNjNqoz2PzKqLaHpSxHUWV+A0
	4PnVsyR/OPEqIA/l2Or1L1KWDtQ0Nwg6QvvIk2RvM+9r3Q/fC6PNlniWtpkUMaMG
	R3j5Y/zd65a47ZWqz/7DSOmNaPkxlCpKPbpVr2tP2yDL98JgyFqdBLgPgoGAZu7s
	byU7osYKwrPedLwPD5YV3HtcwQl14h6Ukw/bjqFmFUs8P6MQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdpk0s2hg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 09:34:15 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94961511b61so508793885a.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 01:34:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796636054; x=1797240854; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=dZTEXQ3wQisdPlHxngerIsTABBqdEM3kPoyIbIrjR3s=;
        b=dOVNAJSkKmLWkhPF9kyXnYw3ksqQpi74huJ6SDZEkjstywCfvg9rJ60KkM3taTXIRL
         8LLOfx3EfWO2VytRZ7PTWv7esVBzd64yvhAD5IMIYig4kCMMjpLjKoRw85T18cHMuQ6/
         18FkP2bSyJKsXsXirvajmHTabp/r7aBx0nsRa9wPdxW6QPiMujwZEHZGJ3fV0xFCoHYn
         JuVWTZuL6y49WLU7P0m0C1B2msHwkXmXw61ygQEzVwJqD++FqNgO54tHoUSTv4hzten1
         +uruBZxGpzTN75wAEPH2X7t+TLQuGopLITxZarcQsgQbK88uyjCSNXfpMnyQ+2Pb3MKl
         va3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796636054; x=1797240854;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=dZTEXQ3wQisdPlHxngerIsTABBqdEM3kPoyIbIrjR3s=;
        b=WOao1TZDHXTCBy+xAYqlTEkt6HrZHGHd1qv7jOCPcd0Ylm/ZJ37csWwq5uq6Wjm3/n
         baUO0JOegRG7RVH1RvwkkM09q5QG7zRFA+qEkXJUMGXxO5AzxILudw5h+YORIm7kGi6P
         L1jLT9ocNmD8kzrPDajaT4KJGTrOKdsaAdkxyktwWcsgY28Kisft3KhhmUKku7aBeBnK
         0elv+QNAx4Ns4AprD9/UrU4SvB6Y2JTqqhDLcE2dRF68x7gRLMy3CT6pQQ9cV0mvPX+b
         ZPRdQ8LWMKL5XYVLkE0Seh35Fp6hi4LF6hKlbzj2nfAziu0GEX2a2ZkxGbjpI09/mBfW
         mvzg==
X-Forwarded-Encrypted: i=1; AL+hErFG86IOu5BKeLt/7qz49TjgN7ERPsNDlNQrpkQjCdfi5OIp3PQ5u81HqrufjgrJJNWmTQkpFMHBZYn+fJU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/LO5R1q5D+Eqb744fOK+HlqFWo80wIIPX0y+VrmfiEhTvBHtyK
	Nl3ffFuWuoZc7wDq3jCUW9mv0rk/epw3gEUGCAFCpukIg3/6mABW0uIdOJYaaW3FN6lt6LEgDve
	EuerBO1dEOnhcfcuWVIu76KsAIJAurszJGT5qQrCu/e8EPzXa+TT1D8J/3DNNiXpi8ZQ=
X-Gm-Gg: AZFdTZck+LLFqXggKOAGKVK42qRJlYr62WgPXN3X56ZoiiZY0FjLabstnqNLt81GwWz
	7Y9SVYC7g0Lo9XADNmg5optClz8SRLgE2e6ijfK6Jc0UvDs0O56Jadp+h5/WlsdkVk4/UiLnYF9
	q5Mx7usZ1zkzxFKDgPi2CgoEu4a+vqEMPKyc2yCYb613R0W8HnrZi3M12/5U9duh7ILgzBUQl/u
	6iw7Q7JfFZAp7oJt5/bcH+YeA1VJeyAWiw2Mi/F+8Hg1HdZ9Ov5eTUIWJXVEfSbx23TggOZ1sh4
	C2bRRGzZyzuxxkjBZ7VdqFmxUg3TlV1TFZ3TNPjkN1SuSIWOLLXhwOC5uYbG0t+ND+DxZR8i4Bn
	XaGr88Mom0SkGWmbe9Gb0UxsCJ53KirwgVnS4gObqvzYMkMxhHq0TLmoHF1YbvsoUKfy3HLSCe5
	Yhl/qXPfN2GWTEUNyeSLcM2/MEh1kx0XYaGpJYWQ5E4IG/Bkfm995bJXNLsg9kXCY=
X-Received: by 2002:a05:620a:4451:b0:949:7572:e76f with SMTP id af79cd13be357-94a827dd6admr1391656385a.46.1796636054464;
        Mon, 07 Dec 2026 01:34:14 -0800 (PST)
X-Received: by 2002:a05:620a:4451:b0:949:7572:e76f with SMTP id af79cd13be357-94a827dd6admr1391653185a.46.1796636054016;
        Mon, 07 Dec 2026 01:34:14 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf17b54f3sm114325975e9.2.2026.12.07.01.34.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:34:13 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH v15 0/2] crypto: qce - Split the crypto driver into core
 and crypto parts
Date: Mon, 07 Dec 2026 10:34:04 +0100
Message-Id: <20261207-qce-fix-self-tests-v15-0-3724c40c8844@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAIx9FmsC/3XUy07sMAwG4FdBXRMUu3EuZ8V7IBZp4kAlYM40Q
 wVC8+643KaLZFMpVfvVf+z0Y6i8zFyHf1cfw8LrXOfDiyyArq+G9BhfHljNWW4MqNFqC1odE6s
 yv6nKT0WduJ6qMgFLycglEA3y4v+F5Ykv9e5e1o9zPR2W96+PrLjd/eWoxa2otMopABSIMRu8P
 dR6c3yNT+nw/Hwjl2FT13EvuaY0isQp4WQy51RyRzI7CbEpGZFM8RI0OrDJdiS6SE7bpkQieVu
 MhVLAY+hIdid10tmtJiLnqDAVmzqSu0ih3cDViZTylNGBjwVMR/I7CaEpeZFAOxqdtyG6Xu/CX
 mrveBBpkgFwBtmFWDoS6D8KNIxNSlJrRdI3jKOPRL18ABcLoF0WwFaXt9ESs5OoPQt3Fra3HbZ
 JnyhiNGZKFLlnjXurPQwSHZTXk9XgAgYNPesy7FJWu4mwTbsbcSyapAOkG9b5+6AvfHyVv8bp5
 7Sfz5/8FKMRUwQAAA==
X-Change-ID: 20260610-qce-fix-self-tests-492ffd2ef955
To: Thara Gopinath <thara.gopinath@gmail.com>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>,
        Stanimir Varbanov <svarbanov@mm-sol.com>,
        Eneas U de Queiroz <cotequeiroz@gmail.com>,
        Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Eric Biggers <ebiggers@kernel.org>,
        Demi Marie Obenour <demiobenour@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Russell King <linux@armlinux.org.uk>, Abel Vesa <abelvesa@kernel.org>,
        Udit Tiwari <udit.tiwari@oss.qualcomm.com>
Cc: linux-crypto@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, brgl@kernel.org,
        linux-arm-kernel@lists.infradead.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        stable@vger.kernel.org, Pankaj Patil <pankaj.patil@oss.qualcomm.com>,
        Jesse Casco <jesse.casco@gmail.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=5506;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=0cnOiU0C27g55CiIuIedAjRTGTmwJNS6xSkWfBixnl0=;
 b=owEBbAKT/ZANAwAKAQWdLsv/NoTDAcsmYgBrFn2S9A1BMtmWk3VStKxvcgJw75FwS29lkAL1K
 c1A8JIOZw6JAjIEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxZ9kgAKCRAFnS7L/zaE
 w96vD/Ykt9B9hF/hGb5LQczl8Ml8sKWr6F5B+t2wiX4AJ5iykr/oQxhRJa/K7ljea4FhfgIk1Em
 KpueVqWgX2KUzfduB19lZjyDXSk4ICpHkDNm9hGGQdfOfqZ/krvFl3PaI32ABreYwQA9mz9XIH+
 4N2Jt6NRfM3zVn4S2AgS8w0lYccEYltlWUR9EnTQrLq0f8qBZscIztlVNSB3131z3fIDueuxwbz
 1KETNK7DsqOG4tiy44ScOsr6S972H/R+/ARAyunQJ7e/YNoEer4VEXfZX2WhmqmuN10sIB6hCna
 bGtzXjcyKJLNm6Xa4DXvZfrMn14pL5png+0MXDFvFD/+sSfPIeukVo4xxLIUzlx3TFoGqfKTbko
 ZC1u8k7MFGh3T/ivtWJVD5lk/vOQlzR0Hrqb55B7cDi+XJ8/Ldn1aDz/1Bil8mlKOPkHCjiPG81
 yFX+6JwpQ97mO/gDlsSnx0IR6s/T71W0K4wGjl1OWJ0W4Uru/Ai2cfpzRm2JGaTrB8pwzepdoFe
 boQW/9hmjDxSi2A6hNbzDDxLdNKlpW0odvQYBjgTaLXrjnrD0lZLM3nmOy7fyfNTECtiN+pujsD
 AhYy6KdvIkROY19CV7vWGbh8mNlxK/i750KrXSEotu9yymKsijM9oyGXhIieRk+P3LsE49GPW4t
 01d43oxZtySOw
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyNyBTYWx0ZWRfXwp1FjkQMN1+x
 R5n2OHOv7xuDNYIa3XDsmHQovvja8kSpayR4HWG9z7aSOqNfTBLtBGZv46YbJVIkdxLtyFr8Ii6
 VQLtayYtWLPw1pExYaOyG/azjRyxXRX6B4pnE6mCe6HhUuQgY8STiDfIlPlzDErr1iYXl1eTC+7
 iLMJNDWCIyW5ruMQnf+NMDphinGw9zeuUxOEo8qyJ1Z00gPEff96M5lPK8melVCc+9YmRKKCXNJ
 uMBVRPH0UWxjQFwiNUzXqNqaCL+x1Bpn1nFHM43Y7J0bT9Ery/l+G8+76+7r2ibB9loPIWzMGV3
 IdrNvYfeqAb6xL375fvbh+2Lb8PYTCBaFnIat3v5RD8G7g3w/U/zcqs1dPs2A1Ev/Pn27RxlQJW
 +puef1prL57mS2A05DfgmlZyF+kORRF+r6teTn8oBakgbcwgjqgqkVTiCM6vnakkgQ2wBxYC9/C
 70hdiSS0zMcGLwcK5hg==
X-Proofpoint-ORIG-GUID: X9mKFlbL8cvvvepmLURmdZAAnz9gM2XI
X-Proofpoint-GUID: X9mKFlbL8cvvvepmLURmdZAAnz9gM2XI
X-Authority-Analysis: v=2.4 cv=SvIFe/O0 c=1 sm=1 tr=0 ts=6b167d97 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=wzu_yjjtnJo_jeqIb-EA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyNyBTYWx0ZWRfXwXupiZ+UAEGW
 a1j3gcdJTYDqBzq4pbD7V1I3QHPfb9BU5vVbB4XGUXVm+gy4W6gSHQPc25gl4SxkXNBJ1aDFe4b
 6fTpn27q+/wDlGnMw48bj2IhINAufuU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 spamscore=0 impostorscore=0 suspectscore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070027

This is a revision that squashes the previpus 4 separate patches into
one in order to retain bisectability.

Merging strategy: with Acks from the SoC drivers and ARM-SoC, this
should go for v7.5 through the crypto tree.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
Changes in v15:
- Make the crypto auxiliary driver depend on the core QCE driver in
  Kconfig (sashiko)
- Link to v14: https://patch.msgid.link/20261201-qce-fix-self-tests-v14-0-7323f051aa50@oss.qualcomm.com

Changes in v14:
- Remove unneeded MODULE_ALIAS()
- Default new SOC driver to 'm' on CONFIG_ARCH_QCOM
- Split the runtime PM autosuspend fix into a separate commit
- Link to v13: https://patch.msgid.link/20261127-qce-fix-self-tests-v13-1-80b601792901@oss.qualcomm.com

Changes in v13:
- In order to keep the history bisectable, squash all 4 patches into 1
  and update the commit message
- Drop Konrad's R-b as it only applied to one patch
- Link to v12: https://patch.msgid.link/20261120-qce-fix-self-tests-v12-0-b5a2a44bc5ae@oss.qualcomm.com

Changes in v12:
- Correctly check the return value of __devm_auxiliary_device_create()
  for NULL and not IS_ERR()
- Fix a comment referring to removed ICC code
- Assign the auxiliary driver name to the auxiliary driver structure,
  not its embedded platform driver
- Link to v11: https://patch.msgid.link/20261112-qce-fix-self-tests-v11-0-b86a65ee7107@oss.qualcomm.com

Changes in v11:
- Rebase on top of fixes queued upstream
- Drop Tested-by tags from defconfig patches
- Tweak commit messages for defconfig patches
- Link to v10: https://patch.msgid.link/20261013-qce-fix-self-tests-v10-0-57162a38a554@oss.qualcomm.com

Changes in v10:
- don't pass a NULL buffer to sg_init_one()
- fix byte order of the imported hash state on empty finalization
- don't recompute the CTR counter in software for every request
- reject skcipher requests with a too short scatterlist
- check fragmentation for empty CCM decryption requests too
- don't use a static loop iterator (duh...)
- initialize the return value in qce_handle_queue()
- Link to v9: https://patch.msgid.link/20260922-qce-fix-self-tests-v9-0-b1aa742e79af@oss.qualcomm.com

Changes in v9:
- Rebase on top of cryptodev/master
- Rephrase Kconfig help text changes
- Link to v8: https://patch.msgid.link/20260921-qce-fix-self-tests-v8-0-107537869a72@oss.qualcomm.com

Changes in v8:
- Add a patch making the crypto driver *not* register algos by default
  but only if the user explicitly requests it with the provided module
  parameter
- Use the "offloader" name for the crypto IP instead of "accelerator"
- Fix device module table issues
- Make the core driver use a list (despite it only having a single
  member now) of child auxiliary devices to register to make it clear we
  have the intention of extending this once we start the work on secure
  media playback
- Link to v7: https://patch.msgid.link/20260910-qce-fix-self-tests-v7-0-cdbd2718af14@oss.qualcomm.com

Changes in v7:
- Add follow-up changes converting the QCE crypto driver to auxiliary
  bus, adding the core QCE driver under drivers/soc/ registering the
  auxiliary device and removing the BROKEN Kconfig label
- Link to v6: https://patch.msgid.link/20260717-qce-fix-self-tests-v6-0-455775fe5f6c@oss.qualcomm.com

Changes in v6:
- Handle all zero-length HMAC finalizations (like imported state with
  data already hashed), not only the genuinely empty message case
- Add an additional patch addressing the fragmented skcipher payload
  issue
- Link to v5: https://patch.msgid.link/20260706-qce-fix-self-tests-v5-0-86f461ff1829@oss.qualcomm.com

Changes in v5:
- Dropped patch 1/8 that's already queued
- Use the pre-allocated fallback ahash for HMAC transforms (Herbert)
- Link to v4: https://patch.msgid.link/20260622-qce-fix-self-tests-v4-0-4f82ffa716c6@oss.qualcomm.com

Changes in v4:
- Remove remaining ECB and DES3 bits
- Pick up tags
- Link to v3: https://patch.msgid.link/20260617-qce-fix-self-tests-v3-0-ecc2b4dedcfd@oss.qualcomm.com

Changes in v3:
- Remove even more algorithms and dead code in patch 1/8
- Link to v2: https://patch.msgid.link/20260615-qce-fix-self-tests-v2-0-dc911f1aad42@oss.qualcomm.com

Changes in v2:
- Add fixes for the full suite of crypto self-tests
- Add Fixes and Cc tags
- Link to v1: https://patch.msgid.link/20260610-qce_selftest_fix-v1-0-1b0504783a46@oss.qualcomm.com/

---
Bartosz Golaszewski (2):
      crypto: qce - keep the device resumed until the request completes
      crypto: qce - split the crypto driver into core and crypto parts

 arch/arm/configs/multi_v7_defconfig |   2 +-
 arch/arm64/configs/defconfig        |   2 +-
 drivers/crypto/Kconfig              |   4 +-
 drivers/crypto/qce/aead.c           |  12 ++---
 drivers/crypto/qce/core.c           | 100 ++++++++++++++++--------------------
 drivers/crypto/qce/core.h           |   5 +-
 drivers/crypto/qce/sha.c            |  12 ++---
 drivers/crypto/qce/skcipher.c       |  12 ++---
 drivers/soc/qcom/Kconfig            |  12 +++++
 drivers/soc/qcom/Makefile           |   1 +
 drivers/soc/qcom/qce-core.c         |  91 ++++++++++++++++++++++++++++++++
 11 files changed, 176 insertions(+), 77 deletions(-)
---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20260610-qce-fix-self-tests-492ffd2ef955

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

