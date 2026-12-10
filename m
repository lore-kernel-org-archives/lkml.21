Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796887527;
	b=mh8aqwQ8rHJbwZJASJ8aMhS44x0d8NxLbN2Hrr3zikrrVcet1TGUBNgEF3yL5PZ6Q7vf
	 CP6ULHmD8jZcjzsstHxLiIY/DSlAUzrIEs5VSiFuOH1iK5DxpUb4KlrOjSFL6OU29cdkj
	 +AQOAgM2n3/pEHCHhL9BboYvGa33T38D2tdHhqsAwByWRCBOSFD/qQhwktL4DwzI3G4ry
	 na7LonE8ewNzhgM0/nA4VMwYevyOOWojgSmCSB71p8UA0eBEk1fgcYWZmnmSHQrDRrCw8
	 DsISXgAWz8211/tEoedwQVUGq++VyjcmpA7a1FTiUSfmvdPJuFsHu1ykOzpmqpy/kLw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796887527;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ozXCkuG+qKEjFOuQKief1OF1OjwWHHNEIu2bifCd1uU=;
	b=jqZu35Ijy+NR7KcSOsxuVO6/tGIEQccy7lUYTW9uJ1VV/R0fNRGEzsWXHmr5FgUu1yFW
	 ixN0srR2A3uEJbztfyjVh0CO3E0zEFuRwepWAtFIX/MkLepCa/JyTpD4ZwQPUvedIDo0W
	 alHa2TEds6J8QqySzjL2xeR1xMq9D3zjPvXQCq9azsg37cwJM7GB8KthtsstduiN9NISM
	 wR7eP9yC49bP8cGqyBk3AaeWvh6ebZLZTqETYe7an/AJyYJsik6DjEAkL+/W0emERFu5/
	 KukU6yT/cG3BMpN5a4riB1wIGA4WEt+7LVek1XQtjl8fIDeGGUwingolXGCjmRpfe9g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gJnt8vVn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GCPeanww;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B897606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:25:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B897606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gJnt8vVn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GCPeanww
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA3XsEM3562597
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:25:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ozXCkuG+qKEjFOuQKief1OF1OjwWHHNEIu2bifCd1uU=; b=gJnt8vVneV7XBBvk
	dUtcjKTzYku3UdId4WJFIOA7xj6RRqWQT1SaQegeTr7w7DeLqAFZae6Vb5Q/5Teq
	H/b+4np1KD8WAimoF5Jr57o09voAVCXNyPRJf/Ao0kraM1Q/W4cJrCpFB6B50FUO
	Wz4LDAM6z5bAQh9BYXcs4cnj6INo1gut0VRzrvAR5wHzswhfo43iWi2d+C7IwZlw
	dRZYnvLsYXseGKtwAgZkI4sTl6L91BjHwNgBfUrskU6h+wUouTPuyGriQV2vJAvn
	Iaz8QPJDehwh5u4aneXeio4oU9F4rjeDv0/mBO5eWPPJd5lqwGvCfc7ugyc/MEUB
	Y8Gdfw==
Received: from mail-yx1-f69.google.com (mail-yx1-f69.google.com [74.125.224.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfdbpt6ha-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:25:26 +0000 (GMT)
Received: by mail-yx1-f69.google.com with SMTP id 956f58d0204a3-67bec5d62ebso3129030d50.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 23:25:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796887525; cv=none;
        d=google.com; s=arc-20260327;
        b=ZV7h9hh5TZxe8TLwudrg6WJxc3j0f44V0XqFiUlacEdHcQlDUcIBA7We7fjHr2l+xb
         OGV7ybVEYbSiosSJZOexg7/5+Z7aO698lVKqdaC2tnvxhytx1EnBC/bX5xQhvzVItobT
         jz/CpcFn7sIYXHA1S83G0zBt+R8F3EqF2p/IKyT/k5q3th48MidelSR6joDCAERE8AYY
         5IZtnx//V6/Vd5NbIKdeevKIFGG7JHs/H8cVK5cr+Ss2C/Led3ToVD5CulWqyVGyX7a/
         lfoSv8me3AwDmCtCtlMzRK0sXusNYnT30vPQ0IZLmKI/dUEuMEqA8am8q12Ig4XYXHEU
         dbpw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ozXCkuG+qKEjFOuQKief1OF1OjwWHHNEIu2bifCd1uU=;
        fh=dRi/unxUOzLx1N2grPzDd3IeTyp3ymd6ruoM0E7gEa4=;
        b=mTH4GatVZesE8d33jaKW7Z3g6ieXc8jojv3FdDC4Y4KXAQTub3GD3HxJOHrgbx408I
         dr5nwfCcn/9B2JQ/IhfsoHbCe0fHd0PWhEHDS8+o9sqlx7+Ecg3KrsnJ6fpxHlaes34G
         33oknAbXV4T/590UxmsSMfRKAwxKRjZa4k+1vysEW+TyNIaT5FqHhtgfRwp30ih1YECk
         4kB1xx8IBLtPn14oOfQszn6uf/R/fIZP1gTFmal4zs8YpS1ZOpLZegh99I0dlFmoYEs+
         e7KkMVXYtYCHkkvq+1Hs5D/bAATP7/Qe8Li+gXnKMgo+2yNA4DNsKiO7gY3nrpgXauDA
         64AA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796887525; x=1797492325; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ozXCkuG+qKEjFOuQKief1OF1OjwWHHNEIu2bifCd1uU=;
        b=GCPeanwwGIal4pvKyUn6SROGqAFkXsyz67cd+LSQRIESAzOS4IeBDPNLUcpzNNhAvn
         m5v1uuBrqhw2qNggUcdU8vzd8VEXnS1hIbvRQ6pgBCOgwYdqkVDAlbclwhxi53GUU+iV
         LTWu95fx8V3DRXxGlFy5TSVk0WelvrtHTWwCNelyjlLp6D62gNfZ8b047Eaw1vm4S1pN
         6iGOowTQxdd6Ed9C++/lLUDJfKjMNnPMC6ODlLGORaiGBFvFphDhDH+XaXfEuS7Al00r
         M8cCzn6U3HtiMaTKJWeVlOwFGxR+WpgWkFBtN26TTd+V3DjhsVYK5SX0UjQi33zMVVF4
         aahA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796887525; x=1797492325;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ozXCkuG+qKEjFOuQKief1OF1OjwWHHNEIu2bifCd1uU=;
        b=C4w1ZlzBKXlfGi6kQPr0rYl+Lc9sy09IJ/grY1+vYiX2mYmkGH9KTt++F18Rb0lgcj
         OirIkk3M+VYl1bKpdIp3FDFAph45V9bmDHE23Ne0M9smxOMTRLlJ7vnjPy0y5w722Xrw
         vB8Xk6KRQGIyfEKHFpH8Wg/xKivXATV5tWXprJQLtT390kns8t7ZPWh0dC6FJ33tbrrJ
         JVDR3RS76P3PrXr+bg0eaEoHInH4tdPzXHU2dzgGteagMM+DPJuYwLrU9vlSzV6IshlW
         ZzWmehPQxq/m3xMWqced29p6w0vE5z7W8Hy9XPxxrlJzeL/oAviv0/m/J4Q1bwGj0Eas
         PUzw==
X-Forwarded-Encrypted: i=1; AL+hErHcRZhmQXQdUdFPZ6zK+roDCzYf/QhUrie/8CW2CJ9PqPrTP6nTOUk25sejaTMJtYBdefc0R7tg6+l+eV8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/A4GbSOzGteE3C5CTRxFHIThSEn30DbvK1XQUlSjjOs7gJq8nE
	Allg0L/w3YDSiqhknEaCOeo87W+v8cb8sFksjQXwcrI+9C+1CDdA6QzmqZDCxsGgCn0uzCoJXdW
	Hs+mvwCAtExgSIVAWog+VQY7YT2vz/Ht1PnOgrKS1yq2OkIZpfyIstmAdY8Lirn4pTk3WV5C8sj
	PHfK3ev3NekkrQSWWsyuFWC22ZAg6JtogVEcODjXSZn7kNjXDW5QrN4bw=
X-Gm-Gg: AZFdTZdJ+WLEZSuftVpQIPylC0ips6LhxuaoXo//hwtaQ5rkzYqVv2wHdsNW1vCSCql
	qfduL5H+6C0SivOd88Ib6IKHJP3QcYZ0/ZT1s+jCOr+xlTt15jrwT+rbmrbPBGktKCWNez7ejsX
	2E5x/WfV20D+LAkKkjFAJXrNcRKqeH31SizKWkKkODDdSDdQ2Pj1FdERc03w==
X-Received: by 2002:a05:690e:13ce:b0:67c:199a:5553 with SMTP id 956f58d0204a3-6802dad9368mr2245703d50.37.1796887525576;
        Wed, 09 Dec 2026 23:25:25 -0800 (PST)
X-Received: by 2002:a05:690e:13ce:b0:67c:199a:5553 with SMTP id
 956f58d0204a3-6802dad9368mr2245694d50.37.1796887525110; Wed, 09 Dec 2026
 23:25:25 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-nvmem-byte-mask-for-split-macaddr-v6-0-a2598b14abbb@oss.qualcomm.com>
 <20261207-nvmem-byte-mask-for-split-macaddr-v6-4-a2598b14abbb@oss.qualcomm.com>
 <07d67253-5719-4a71-a199-7e053f25584c@kernel.org>
In-Reply-To: <07d67253-5719-4a71-a199-7e053f25584c@kernel.org>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 15:25:12 +0800
X-Gm-Features: Aa3M54qkROLFLVm7tin3Fa7QBxy2wP095rsCuv-SPzixSgafRykDpBYE6878U4k
Message-ID: <CAPTcHHRBwxiz+J-OchjrWaR-qdARMK-mp2dL6se2HPbNYig2Jw@mail.gmail.com>
Subject: Re: [PATCH v6 4/5] arm64: defconfig: Enable Qualcomm eFuse Ethernet
 MAC layout driver
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAyOSBTYWx0ZWRfX71yzuxaA7vmk
 TurktMqRj1wGxtGz7Z9h6T2ogZTIBTP0CwFN1F27jwsvSkOH52GqDhALtlDtldblPRqrTPfXUTW
 ZDPwkXIWEMpFKozQ9YXVXhv1xi7/7cs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAyOSBTYWx0ZWRfX36zv3wQgF9LG
 uyGyp3EQklQRjWw0zeBQfKbXFiNbZ002jTiymxRlv/EEKghVFglsg3jkEOg8Y8vmUs8fvNeRvnA
 jDgPSiFNfiRetaCyB1Gk4FMLjC8+8+VrqUaWItBylKBZ00Ya/+rJJih0fWFjYyJVmPm51Gn/4kk
 DAluN+4g1EI4UuXf79liWs1cN+UrJzw+WbFDL+lI7zuxVDYKWofJ76pG4Bm5MRPdWqM65GwFdyh
 M4qGH9TaXIJbyMZXbGXWluRzh1J2cK5ewlGlZ+nRqnJTCrZnKtTyLr6+PKeQ88dwYXfWWincFDf
 NY2nDoLWy0GiByb0r0OYchRNy3Jo1m7Sa4OaAud6f08iE+Nz3HoyY3Z3vWAOuYy2XmXOWhGkCEC
 8FVDeYMsymwcnyigokc53kreXnvVw6Ay09Kmg/4i7jUfsFM/o+ymM9ObpLWDGPcHzO77B2Olst7
 UmiecUjzRaGzliWLbMA==
X-Proofpoint-ORIG-GUID: BpJCE681jWhpEHAorXkgK0QTIF0yjT61
X-Authority-Analysis: v=2.4 cv=ZYKIpcVA c=1 sm=1 tr=0 ts=6b1a53e6 cx=c_pps
 a=J+5FMm3BkXb42VdG8aMU9w==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8 a=ZIpAd3XEDRcYAsm21e8A:9
 a=QEXdDO2ut3YA:10 a=Epx66wHExT0cjJnnR-oj:22
X-Proofpoint-GUID: BpJCE681jWhpEHAorXkgK0QTIF0yjT61
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 clxscore=1015 lowpriorityscore=0 phishscore=0
 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100029

On Wed, Dec 9, 2026 at 2:57=E2=80=AFPM Krzysztof Kozlowski <krzk@kernel.org=
> wrote:
>
> On 07/12/2026 11:58, Hongmei Xu wrote:
> > Nord SoC stores Ethernet MAC addresses in eFuse registers with a
> > non-contiguous byte layout (e.g. bytes 0-4 and byte 6). The eFuse
> > registers can be mapped as a QFPROM device and exposed as an NVMEM
> > device. Enable the NVMEM_LAYOUT_QCOM_ETH_MAC driver, which reads
> > the mapped eFuse regions and handles the non-contiguous byte layout,
> > where only selected bytes from the physical span are compacted into
> > the 6-byte MAC address. Without this driver, the Ethernet driver
> > cannot retrieve valid MAC addresses on Nord-based boards.
>
> SoC lacks Ethernet MAC, so this cannot be used by the SoC, thus still
> incorrect reason why do we need it in defconfig. Explain which upstream
> boards need it.
>
>
> Best regards,
> Krzysztof

Got your point. No existing upstream board need it as of now, it is
intended to be used by Qualcomm Nord (8797) SoC, but the etherent
nodes are not defined/enabled in nord.dtsi currently, (it will be
enabled later, we are working on it as well).
So this defconfig change should be raised together with or after the
ethernet node added to the nord.dtsi, is my understanding correct? If
yes, I can revert this change from this patch series for now, and add
it (like below) whenever ethernet is present:

ethernet0@0x1a000000 {
    .....
    nvmem-cells =3D <&eth0_mac>;
    nvmem-cell-names =3D "mac-address";
    .....
};

Best Regards,
Hongmei Xu
