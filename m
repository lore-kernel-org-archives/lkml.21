Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796033781;
	b=zUfcLxKspbRSzOqdrO1wkATa0Ya4oALktAb8ZVtuZ1UdRIbIWv8PD95/ya4wK06iaVwk
	 ogK97IQmWbOjvcwNtgtwLn3Nq2Xvh2qp7VE7roZJ9cgwhsjrplxC0E6BQLE6jvSA7owWt
	 7zKNwxQlUbM54qDDzljFkKMaCQyfLTC3qndURu5bcgJy+WGDFyoIruRmmKSvNlqG/6xKE
	 fYnZ3b9nD5UMR2EQucFUwSUYVIKvNCk0TXb2fLEOyg3m+Zo19sKVV8tbraThdcTTlnDd+
	 8T5246KQSbF5VH3GMlL0Y643afl/iUUj8Ccc5+rVPo0ul9xEzzgkqLOBh+00TtIlZGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796033781;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=9W5ERQs/Yb3KgO/4PDhX/wMZVw2Q37eu67U9iMUNYzc=;
	b=n5wGiz/azhTcO7vSYAwxwiP9NRwfsQ1WK0/P4c4mepry1E+1snyYLkQDmR8vd08Rt97J
	 CDkmXgdDYyAY98HdSby1uEN5QkQbAMJa1RLPe7cIoaNXfQamfvyADawDu6q5wwP34rvkc
	 HRUnH/2YqbY0HLsLnrvRTrcjllX9ftqevv8kPuBT2tBOFXbpNCqmiuADKRLxcWfPO1E04
	 LTEvOjb6bPjzK5CxANZSBT5BxwenqYjyLWZVbNgkXfAqUkukYy39wJCkOK2iA0Q6X6Dre
	 T8P7Ri64dh8SaSyc0mRlu+F5jpMXgFA1Jgc5IVRHWbZ7sG6x3wr91ru2R7GAWGjiVSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NVnJ+ht6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=a2+M1VTq;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8007606A332
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:16:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8007606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NVnJ+ht6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=a2+M1VTq
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9VH1S367495
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:16:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9W5ERQs/Yb3KgO/4PDhX/wMZVw2Q37eu67U9iMUNYzc=; b=NVnJ+ht64oxuWj8o
	kN4eLgW4VrYazfQu9/k1ow1rWswBXgd6ItVAPMWjeqjO7FcNgjEPPwbH//+gVMq6
	3kEjc2h4E7S0J4r07a3NCBN4V+HSfe3NkuxMGGm+jMNC6A1r4dIs1G5OQy9mfL9G
	0vTNXOg9QwxjTLWWAJfXaHcooH8u1lR+2SNzQ1TIsuwvPpORzCN/HCEsfABjopCp
	6T62Tsywh9Dx5yBniykR4GhoOP9jU5CUREC2RgQjZeC4DnZ4rzI9igVwW72AvYrP
	HJDC+C6EMpSrX55KMEaszdOQtl/5m6OgNhBAvok8+jFSL2ss++5O3ytZ84flEXx8
	k6VOvg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j90c1sk8m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:16:19 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-949dc497896so960462685a.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 02:16:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796033779; x=1796638579; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9W5ERQs/Yb3KgO/4PDhX/wMZVw2Q37eu67U9iMUNYzc=;
        b=a2+M1VTq5npn90jO8+d6lmhLKIbEqoRzEjeeuU0ipLYJpqjwFUQxoXT+CWfkSwRm1L
         jk5kOUmAN/NF7nCw6MiSHZJTfTT1Jb2j+G9YZm9rJ35eb5KaGkOXrQa3DdA5UaGKpcpN
         fSqUSr7WeqfNJBocpB7hsdta6SplYnObF2IRcKvim7iIDR+xQ612dH02mZ3aoNLluFox
         hTABGd7do+oT8OMJTCfyXJdz/08gksUpp9AdIIGcZkke/Wl7C6KGg+6c2akxnsYk3ew2
         VcjsAIa0DznBjkG5p/OmhKAs4EG223G/VQcHGcl/CAnVotVuJgutOSLx0BJQLVPk/MTL
         Yecg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796033779; x=1796638579;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9W5ERQs/Yb3KgO/4PDhX/wMZVw2Q37eu67U9iMUNYzc=;
        b=078xnWgGFoZku6Zctv70DraHumZyuV3rzYX88fY+DWOqLnhuYKWpKf30s0pLhngb4N
         3Be7dlsU2Qc/9BimkagZ6oiCMP28s1EymxHX2PK2SwBtzaufIL/eq4nj4pIH+WPIokJS
         r098h0Se39yZbUwtjaGQ7eoTdvuOoZPjJkbPW3bf7VS6QCD4l249H8fqif4w58Z4n0aL
         rfM0ThbYkI44bJjHETMk491N6RGQNKCrqSPDlsTeHB/Yj+wEr+2q6MfhsfeVNQBmz9CY
         0yuF0qR6dhEg8vTABTYrYqXLoaKEgdoJ1Ma+TGluS50+CdSUK3Yc/Gx8Ca+tfgw9G2Yf
         16xA==
X-Forwarded-Encrypted: i=1; AL+hErHimvF5p7on3aPXF6yw768RjzUw2hU15PjFVIg/otmG01UejZeneogFT9VHamKOGydmfY1NmRc1caulufE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/lD7sHJU7vg1VW2tRe/oEMRaXvWYbuqDkqHOuU1YSXIcZUS8T4
	QaHuoPp9G0AaAGFl2uBBG1rGz43rQPEQNwG2yvvXXT0wm4YExKcnr/I8CaI9hRoN1OC8mdOpb3O
	rkDsaQYfv1RHB3Lk/dZX4VNxFsGB3v9cNhO0LzPR50q7frato/G2nUB1gXOeO5KHI2vE=
X-Gm-Gg: AZFdTZcMZ9PR0HZkvBGpVULDt/NBcnC2CqRRZp2x0DxMibiSg9wCjuv67xw1R2iZgil
	HtmAQZfr5mB1bC4K3kZHCBm6GTENKyLZ1/Z8uPjQnrHOs4wWhOBZcbtp3nOR4uL3coTcQuf1lhl
	Ap4Y5FNgswfUVTtPUVS8zW+YUrwXLkFvjksRHQfpbg4IHnzcO3uRN9FXbKDyjcambq5HVk6/eaH
	42r3WBlOm1W8Mv1CAtimmDr2RBbDGikLNsSJ8WdIf609C9c/NmQZWCSg/WJi01lA4Lx9038Kxe6
	rG50AgPVtUDFebhu6gpAnqqq5ToHBIuBAfEAli+DB0L22+kb0U6PJJW6gtwMiFgsiRYC/kJTUgN
	a8LaDkOurJKZJh7t4D+0PSm1BtIFbnJwIvh6HrK1ywaS7baKDp+LQ/8FRyHV5PsUm4dPH8hXt5q
	kKhqrJ0F1Bb/1+eOldYBB4mubSzuoTJAZ4cnMScLLZa4aGCZvu6NFyHt1UkmLPgg==
X-Received: by 2002:a05:620a:6491:b0:93f:565f:e46 with SMTP id af79cd13be357-949bab32659mr4983338185a.52.1796033778883;
        Mon, 30 Nov 2026 02:16:18 -0800 (PST)
X-Received: by 2002:a05:620a:6491:b0:93f:565f:e46 with SMTP id af79cd13be357-949bab32659mr4983335785a.52.1796033778427;
        Mon, 30 Nov 2026 02:16:18 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fec7sm60976386f8f.26.2026.11.30.02.16.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:16:17 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Stanislav Aleksandrov <lightofmysoul@gmail.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Konrad Dybcio <konradybcio@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: [PATCH 0/2] pinctrl: qcom: halliday: Add the gp_mn and gp_pdm functions
Date: Mon, 30 Nov 2026 11:16:15 +0100
Message-ID: <179603377333.18262.11337619133029970073.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261126-halliday-tlmm-gp-functions-v1-0-b8543d6a83eb@gmail.com>
References: <20261126-halliday-tlmm-gp-functions-v1-0-b8543d6a83eb@gmail.com>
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
X-Authority-Analysis: v=2.4 cv=R7+WitRX c=1 sm=1 tr=0 ts=6b0d4cf3 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=XrskGSP87xW83rHnwWQA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: 4R8xOKiSFEjbEy6wZushvcwXX4bgWR63
X-Proofpoint-GUID: 4R8xOKiSFEjbEy6wZushvcwXX4bgWR63
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0MCBTYWx0ZWRfX6eibVbT/Mpzl
 HMAkJfcwzHTrvpVRAR0vFP0FAxJR2Xp27qFWvKPH7DFPZrOQ/Rtm+kyfGSbWH5ptBtLhuEPliLn
 /NzMKNqdq8JGe4/xgb+cW2RMrPqcbbCnYqCJoKGj5FYTatquVyPvoF/wL8WujSC8VRnad4kkBEY
 ahO2HxKRj8WeS/xi56GNyL5SRUJCl8Ob5FvDBKT0qqwMDCuCdVmy1jn9d++WuZlm7el4r4f229k
 S97PgFs/EYo5a4TEw9Co4DkWEPN0euIM9SEXIqJhMuZXlcf9RmJCf5sUjeg3mPqRIRRgJv8c9He
 A0BtsCXx3ymuTumUK/+c0GrY3+Ee6RhuMLkEsEZ+SfJFYfZP3wFg8ZF9bCzo0XIpflrGmoKkAiv
 2vzBcG6ypPPMVKbSg0fTh3nA7dQUU0c/CAuveLpi7ZjdCyvgubpotdO3BJIoVVAca6Yy2yi9+QP
 SVfZ4rebiMD0L9y4M2Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0MCBTYWx0ZWRfX9NI2NXyNJp62
 mEMBwrrgbHfingYIo3im4JDPCf1iQEfvRKk8ff9Ke2DuAJJiq9XIhFQDz1kb5gYMj3zd9NI76Or
 4mEap/pHr3f5NLUAWoJ7rHI1p+1ea+c=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 malwarescore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 impostorscore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300040


On Thu, 26 Nov 2026 15:22:31 +0000, Stanislav Aleksandrov wrote:
> Konrad Dybcio pointed out three pin functions that are missing in the
> Halliday TLMM driver [1]: gp_mn, gp_pdm_mira and gp_pdm_mirb. This
> follow-up to the applied series adds them to the binding and to the
> driver.
> 
> Qualcomm's downstream driver does not have these functions and the
> Galaxy XR does not use them, so they are only build-tested.
> 
> [...]

Applied, thanks!

[1/2] dt-bindings: pinctrl: qcom: halliday: add gp_mn and gp_pdm functions
      https://git.kernel.org/brgl/c/54054c33e52ac186659fee0167e79010b2540aca
[2/2] pinctrl: qcom: halliday: Add gp_mn and gp_pdm mux functions
      https://git.kernel.org/brgl/c/8646b65fadc110a6b7ed7d07de5f2df76ffa2c2d

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
