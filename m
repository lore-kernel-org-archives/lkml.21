Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797347831;
	b=PW4ylCSbM1Wm8adpx6XIuBscsVgWRASljMA//rhZ/OfTjP0tjoFqPv6f8CFCu3WXLoHi
	 3SaOylaf+uKFNvNP+eTGCayVAS52ntTeE2Hb08QWmUNGk4tDoIPCEYbAaOSwhfQeltBJZ
	 y/NrNgzP+aI+NPBaMaFrHSTuCGmS1CctSoVdyz0fDxKkJunKDgA6Ml3hdW05GTltjXZiw
	 6C7zzDkQb5QpGGWdh1CCFb0StSkOynDi73kphF6zhc/vHR0bDYjR2rij2R/yL5R1Q0Aee
	 2lTsyLzjxOq5FOIBzrGDfP2+DqzNuBQhS8Lbpj4hLb9nZKqPe036J6pWsAPbwW73lKA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347831;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=LR0FlT0/shDA3ex4T8JsvUepHEPwiw6mF62Kb99HyPo=;
	b=KEKDY74snd5O+Zi42RmmJI43JRMIGasiJGdzA9oPLAbwMFNL5tLfg9+mpaAt/o8ikdkr
	 Z2WHnfnarr9H5a2XWL0fY5eHf2uza5LnABwDYsUPNXJXSfIDgNT6/QOKuALpIZfzdD0LG
	 iLrdDURCmKIwHH9VFx+LBvcRalKJMzG2DCSFNCUJOFB18C4mkPA2HiQL6uust5isAW6D+
	 APw+tW6oGacnF3NDNqtpoGT6MzpS5AXXYGcWNY32KqyY31uzsMVBssdFAfF7unjZri5LE
	 pHEhxU1rSfQNU22S8+DRavlv0/hGgnq7Vo3CHTbCFKaKSZoXANETSUj9BbajiT0OGoQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="D0P/1E5g";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="E0/U4zaM";
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9030F606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:17:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9030F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D0P/1E5g;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E0/U4zaM
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1FHx2602921
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:17:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	LR0FlT0/shDA3ex4T8JsvUepHEPwiw6mF62Kb99HyPo=; b=D0P/1E5gj3dR2lMd
	HwkRN///MMDohGKV/gMCJBUQ8artPU1/oWmfpVWmwAtDgu2NAsMH6MrOoSjVFUNo
	No5ljeaZ0wATJWzYQfK89KmBSUZ6IU0JYuQvJI1HjmSzfaEa2RtBNuAHt0dOW83K
	rY49cEQfDv94rtXlQ/25cUEAATAXck+Ghghv7AxQjfCrE6iXgJK2nybYjemXs453
	8fmYzj/Ip7ki1JboQUbRvNuEK5oenLtxd7957aUyF5L5Ho1qE+TUB/Sul81QR5qo
	znWfTpawmSg9f0Qjp5GYOJ1DdAs8NkwwFBcr/nVosUJB9L7+u+7Rz/skIyjtanxt
	ITx1Sg==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk0ma281u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:17:09 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f0651873abso12052905ad.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:17:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797347829; cv=none;
        d=google.com; s=arc-20260327;
        b=LvCoDLILAUxYUCfDaSeONPSdLF0UTzY7GkBQvwdw48VV+RcPDoeoy+ZjMlmGJTMBUD
         MYfc95eo60K6t0/eAAAB3QIidv9BUQHdUiTvGzDQ4BpEoHzFvJmLKuKu3CiKf9kN7d/2
         yHwCg5Radby334kNErWrv3zxTaWggUfM7kKzMF8CdQGk1P+GWEvGur83ASxVU2dicTRk
         +Q+SFcmuJDZ7NpqzkmVCnlwIJ8P5oZpnsQ/Fz8MIs1uzAU4vuRftfH1/o9NEM6BIbUAv
         UhrF8Ju/qyTxL0v7vjym+RL2ADjE0fAMaolNi9MaWzs9QSY869TffrET0F95zipyKxrg
         R7/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=LR0FlT0/shDA3ex4T8JsvUepHEPwiw6mF62Kb99HyPo=;
        fh=Jx9kznGUTlD4qNJIbSWOsLEgnQ6ToT8xFN+fZoZzK8w=;
        b=FSWRkqe7hcHln8fvkBIdatpvMTb03NtWRqPqKfYy9y8daO7gLMefrugGfO9kTdN6Dj
         oeu8u6SoUcz8ALyjt+xUnbid7ZShYMxQZsT7Ur84hFeujLGA/3Y2wcEvTDtGW3REEvn/
         aHpzPi1XTY/nGtquREiz+37iVDZ+G2Ax6ZEmv1QqIYAKHbDIs1NUOshhotU7CLxie/WC
         5e7FXB3nudSv95rOYdRpT+pO4kWUKExBUZd2R80OTSoOxBK1z9eWbNqxeDPqxhZSEbYK
         7yMt6oEg8fG3Qcue+AGpbcGvLAb0bMIyNDMaHWWYUOFhUCt6uFE6O5WYlyBJz9f3PXE6
         lASg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797347829; x=1797952629; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LR0FlT0/shDA3ex4T8JsvUepHEPwiw6mF62Kb99HyPo=;
        b=E0/U4zaMO/vbhkIEKYPIL05zhtx1yxwHF600tK1jPLu4sr3uxlF1Wtez7eFyLFR4XA
         Gw2+LJH3ivAjCReGJOrVbtEhVIkXuIQA7FUMAnFxBu/owVQY57uOnoqr6yiKg7gSYp4r
         sBGXzcnR7EnU2Y9neV9zReOANz2dmyrJeKUGEn8ZpgYYdJOUVhuzOvzuvkiXxpMF6H3A
         G5MSs96i+yGyb6XXCtYplBkcJZXqfxLr4w/jG9R0D/FTJAhkVzdSPA4ViOFo4qdboCqT
         hG2qxSRNpApoVipEmJnIsovBIR4h4e7X5Ix1nvGW/gMBzb3JODl/xx7yVws2JyekQw5Y
         P9NA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347829; x=1797952629;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LR0FlT0/shDA3ex4T8JsvUepHEPwiw6mF62Kb99HyPo=;
        b=A0u2hlDtnB4ndS2DgsmO2uYtWugkX0JZRLE+YoNraZCfX9dnBN0zdMVD/1+6sz+P+V
         CXxQUUkFMyKQe9gwxHnUiJWztDHBSjmfWWHXJVqd/kw4lGhygLLkVL4zDPHGN/n6Zssj
         wX1zknnW99iIgScrkWaerFqANrFcynMmNzyddx1lY3IuCoPwWzvFQr9SytOp4VLk11C3
         uhlpXAX8t9HNg3lsfeU83oD5vf97jyIV/zazKFrqJdZBEr/kzkYUiCIouyqFtKNSgtgN
         DE4IV6dPLlntR/5IVJhWtZ+qqN90syw83e6AFv/qcEFHH1rSRS9LoXk0wzavG8vXuWkE
         W3OQ==
X-Forwarded-Encrypted: i=1; AL+hErGLzdDksPWZhwVYUbYHp70/2btlGzTqvx0vPwoJQXQfjOid/fRCo7T6/OYtYTy8Iij8ZBXcLFKpsQ9EXC4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHQLMbJ3V8/o55wm3CGfHSd9zIX9Dw3AyQKM05Bu5vhYHmWWq4k
	OKZc9H/W1cG1hG8knLdrXd+2JpxYxfc3D5j22VoDt8RF04B40/nXqzR0dyfvYFjvPxyVg+tkQXq
	eAsfUzJ+iQiCO3VMq7cQOCV5+GC7A7Xdq80jbdgiMGkffqTQubR4/ZmrFapXO6bimD6pEcva09r
	eULaFUc4FNmBWXb6K0S/7HztpOW/el4I2tfi4iCx+afw==
X-Gm-Gg: AZFdTZeXDyjAbzQJEBPZj/LmVIeP5gO+HaBelHF1g0GMoYg94wP9Ho8E0QuWJY3+0jd
	/9vjA94iMWD7DfDyI9/Gv5nySI1qWErx6+mjI84+oHURstZg0J5fI5HbBfA3/CZRbAKAzUOZxaa
	9hQHelSk4FPxCqFmHN3ARw/+l/ykGLk05id8G5+sjxaN3wfzWojnWe8wB7FN2wOXJ3ziOO
X-Received: by 2002:a17:902:ef10:b0:2f4:9845:e46c with SMTP id d9443c01a7336-2f5047be3c2mr22751865ad.65.1797347828620;
        Tue, 15 Dec 2026 07:17:08 -0800 (PST)
X-Received: by 2002:a17:902:ef10:b0:2f4:9845:e46c with SMTP id
 d9443c01a7336-2f5047be3c2mr22751445ad.65.1797347828097; Tue, 15 Dec 2026
 07:17:08 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202-mt6797-msdc-support-v1-0-1e78263a95c2@protonmail.ch>
In-Reply-To: <20261202-mt6797-msdc-support-v1-0-1e78263a95c2@protonmail.ch>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:16:56 +0100
X-Gm-Features: Aa3M54qJQY4-V-9ogbUj8gtvjdWeFY_KmeJHhV9XD77HtWen5QJwAG8ug0A7Ujs
Message-ID: <CAPx+jO9nLgKLHgE63-XZS6xCT5iBCGnC7v2Zw-6km2NY-s__ow@mail.gmail.com>
Subject: Re: [PATCH 0/2] mmc: mtk-sd: Add support for MSDC on MT6797 SoC
To: bengris32@protonmail.ch
Cc: Chaotian Jing <chaotian.jing@mediatek.com>, Ulf Hansson <ulfh@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Wenbin Mei <wenbin.mei@mediatek.com>, linux-mmc@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfXzzmLrjPTocuX
 uG9lwgx6AIWtMOKgnsrP0kXQlDXMGzmTpZa8AdulOO0FfdvcRuLuXy1rzXWwNJikIo9+v0LU05L
 vOqQOg2JXSHcGyzbR/ZkqVZ2uOBo06A=
X-Proofpoint-GUID: 5BjFbYQ6zCbV611Y-9YDV8074Iyi8Zhg
X-Authority-Analysis: v=2.4 cv=Qu/LTlyd c=1 sm=1 tr=0 ts=6b2159f5 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8 a=zrwDylcZ_elSdy0zgZcA:9
 a=QEXdDO2ut3YA:10 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX6HbwECDBBcLG
 Btw75hRHSLGnMq1XSuQOshrg2JnZKMgPrmVJvR3OODf2b+OhEU3GyW/0fg37oZKX5Jw08xxJU/U
 TZWdsz+oj7iuIOGHAJyFL+punS8gEu1jSa4DRvehCSOTLBXeVRwXw//zsBdOlaG6BubOaO5Lvfs
 q8UrMdN2Nkf+CdFsyFjB3sCQGHHFe6ccaYx5lEF/owvy/40BSBLYIQmWzaruOlxjV3v0HFkTUGd
 dsOtBc1Drc9Zlsj6c2s+C6V6bonDUND9MVhW+RdRC6jAJ58ZIfimdnYoRI+OxisUH/EzD1MUdDU
 eivncrf4hhRXHjBRoahc3RCx0buO/jtVb8SoqOgbrfSSNWgT2R4ZJ6cUmNDUNvlIjPdxuqSoqbK
 AF6BUKVsM09BTfczDG+2DzeUOpfPjsUcxzBQPU6/wNJ0FP3F2zmsMqxhq59PacujI9ZtGuyXj6K
 pYzZXCyjjI7PmssxQ7Q==
X-Proofpoint-ORIG-GUID: 5BjFbYQ6zCbV611Y-9YDV8074Iyi8Zhg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 suspectscore=0 malwarescore=0 priorityscore=1501
 adultscore=0 impostorscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150060

On Wed, Dec 2, 2026 at 8:13=E2=80=AFPM Ben Grisdale via B4 Relay
<devnull+bengris32.protonmail.ch@kernel.org> wrote:
>
> This patch series introduces required device tree compatible string
> and platform data to support MSDC on the MT6797 SoC.
>
> The associated device tree updates (adding MSDC nodes) will be submitted
> in a later series that includes many fixups for the existing MT6797 devic=
e
> tree.
>
> This series has been tested on a 96boards Helio X20 development board.
>
> Signed-off-by: Ben Grisdale <bengris32@protonmail.ch>
> ---
> Ben Grisdale (2):
>       dt-bindings: mmc: mtk-sd: Add MT6797 compatible
>       mmc: mtk-sd: Add support for MT6797
>
>  Documentation/devicetree/bindings/mmc/mtk-sd.yaml |  2 ++
>  drivers/mmc/host/mtk-sd.c                         | 14 ++++++++++++++
>  2 files changed, 16 insertions(+)
> ---
> base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
> change-id: 20261202-mt6797-msdc-support-088b9b4c18d2
>
> Best regards,
> --
> Ben Grisdale <bengris32@protonmail.ch>
>
>

Applied for next, thanks!

Kind regards
Uffe
