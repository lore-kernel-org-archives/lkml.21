Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797586474;
	b=zQ7iDFFmqx8vcs2lZUFzGRICh5QIV8A2I1aNAb69yyo20/thUMq9oUgodc3ONRvnh7ZK
	 UdOoBofvhqosaMORtfdaBWEgrkNJ/VsJydFhw9rCGc5TpLVaYPQoGPY7VgOTaeZJT2Tmi
	 ztH56tZbROEUVx1deADbYYpeFM/pRefki5NZ8Ba+2TEfiByA5I4YrScBq2a5Ou9H7fLxC
	 nCKTeESt1A7aLy4jlFS1nTX56nR0Az32GPLRD/0C4ywWONDlEqlTNZ1JZnVNfPZbQztMc
	 ytJL8LP6gjYhxF31RwIl0iReQ3EMbBVkR0CIn3e41AAe9lqcZEotvKeU0Z5FK033wnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797586474;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZZFxd4s8Ihp+YZ8LlUfcNEKEs1D2hZKYHGOdG+6OkRA=;
	b=5kUE38gsbZatIQxWzZLzuhNnK0kdxY7jg1zDxYMgCRicoKPixr7YXc3sVUuMKb3V5G9v
	 uiYZhRp1MEtqsvJ1Qpnsr/ghjFz77WnhU7cRrjFFeGPSffVLXUBRxS7KB+zBhWrIFx2ES
	 0XwyGuBr8jtmRK6waU7J/QYXzEK2DVdbzt7JnVulf0WnZ6VONVoyyCWMTuYp80/x5+IO1
	 aDAGk2MTTR8xoOVARKZFA+FLf1rxoTpTVV1qIVUuMLSr2oKsKPcOLLSsUg3YWAz8oT9qz
	 JS34g4y55umedV9GqqgOPNmapZ8G/p57K7+wC4hjd+iSpnKBa6FgefNQI1xNy+zyASQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cz57CAMX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IKcwcXnE;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4A88606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:34:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4A88606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cz57CAMX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IKcwcXnE
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7PvbH1470314
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:34:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZZFxd4s8Ihp+YZ8LlUfcNEKEs1D2hZKYHGOdG+6OkRA=; b=cz57CAMXl0RMor1U
	g0BS+LOT79pGYais1unXh9fMeZB//RuFdBnjmgiIxCpfJeXtXVTV6BwZjofYaYgO
	8NrMlyqKVZgwSwaPwJB/V/7IVaLaPMHBHuNQaSHUNP/QQfLVYCu7W3q53imiwR5D
	ncq2aghpAerw4CogN6N01PqM2SemvIgWDzwZirncTBDniuZLJNa+s3Jg+2V3gwFU
	uXx81XfHiDnlmsH427XsEso1eWIZbd2sBCfJA37ylDwuwN/bLQxzzj+4akxBXL8Q
	N6FPS4NbMe3ElsIY+RhZHCUjFrw1r8bOv4y3rt/XDjREI8i0E8UlZNWaH/Dod+U8
	1hb+xg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmum59ktd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:34:32 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94e8dbc494bso43162385a.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 01:34:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797586472; x=1798191272; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZZFxd4s8Ihp+YZ8LlUfcNEKEs1D2hZKYHGOdG+6OkRA=;
        b=IKcwcXnEdhUc4sFuW38g6FyVvGXUaF/AO3UVIyu+ultafjE1fa3cPu0UOdpXlSH+hE
         3ygO2LgFXQSAV73ctmp0LnAJVEPe6nixnAuMbkhMeHUbBl5+o4hKo9I89vpdN/CpqqF9
         iP3SGoMeAv/dS5vsjXAmg90N+GddUN/H3hKXv1wjqN+c6a9N+ltUBkKHaDQQVnMC9kgt
         Ma+M/i7Bot8vZ8jQGB/IunT6clo+swYbAEi3c+G18TC7f+Uwzsqhs0YdhZa0TGGVANna
         TRrxzV8jFn40f20tkpzKh0q2gaeOXynwrV/GD7MTENX1KzaeKVIE9lj1FzOF+y8ewsj/
         0ntg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797586472; x=1798191272;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZZFxd4s8Ihp+YZ8LlUfcNEKEs1D2hZKYHGOdG+6OkRA=;
        b=Nj/7X8H8F3h/cIXW6sdwMgbX2vGs6HAUsvPAxH8ze3gxJEtIJ/mhl7Vi46y40p34HD
         eH+HDupi6i9879y4XUGyczMC9BJXxUx/MG6ulDF4t7QJpGnXsi3PABJgetBaKuTrrurN
         E7xWrhQLo2JPhNkFZlDBNlZ2FsBtoBmn/hf10bTJBodAGHdp5Qvy51bENsZWA4Z5YCsY
         njOjpW/vfHIO5Cp6+MYZl1KSMJ0dF4Tl4uBMXYTSodgQdPRYOsjojFSePmmtiI8Aa6VM
         YJ68VW7Q3I5B9Hoq7Bk0vPDGI8ui62U9T/z/euDYKHasfNpEZ+6h2W9Jg/QogyDTT+F8
         M0/w==
X-Forwarded-Encrypted: i=1; AL+hErHMY5mzHnSqeHdyHM1PR58NUzNwMqiayQgjIxTiF9eLxQlVnhLAHHzczwV6NFhnWJbkfxolyrE+gCRVKU0=@vger.kernel.org
X-Gm-Message-State: AB4q+uH2DDIdXPbex+NlznwG4N6Jgg3ljZPg02bKqboE9Ng+ZubM9D6Z
	D6EkVMyplR0xTjaevbliMykD+k/M4jn1fe8knY0R5r4f6n4/Li1H4nrEpalOBa3zEsBa6M9ot5o
	Nh0Q+sr5nGuS73RnmrIUf7sTqJcg0K6q+3HjSkQdp/uLfrvwFxyM8RAkxxHmoD8XRnQQ=
X-Gm-Gg: AZFdTZc3/23UqqnZAQMg84pKks8WohtAtblL2eq1FpRnTi1w66uZWSOxTV0ugPkWRcf
	gho7zR8aMhFXx4RS5Dxl6MWzMvBz+8wRZ2e72ZIgv0aRon/s2vjVAg7QFzwxmDKv9lS0FDyjrZO
	ycbWxWLQpgTxbxnI3qDy4HzezKZYOoKlLkMrFC1T8IpiCNwuG7vmCGTpknCfTztAwkl8p955Twv
	cTFN30kimLa/wnTfd3bncaJ9sDUqBNc/zFEjHHyNgqTAQpONEsKoZapXVYtD9pkaGJmNhbDSXpC
	708ig/T7rxc06IQD1xmmwx71V3oKnRqZ0BJgIS/UQ7dT6Rtgaa4QQrXMlAxTeoryPctHSFTFWRF
	zVqvmV8wBQEH9omcnm0zP4lRT8BiRFKNIM0Tgp0oAudyTdFXhg8++ZFaUtocNbdfQ7byd5J9+ph
	WtLRr70A==
X-Received: by 2002:a05:620a:2149:b0:94e:49e3:b32e with SMTP id af79cd13be357-94f11d0f3b6mr849226385a.3.1797586471882;
        Fri, 18 Dec 2026 01:34:31 -0800 (PST)
X-Received: by 2002:a05:620a:2149:b0:94e:49e3:b32e with SMTP id af79cd13be357-94f11d0f3b6mr849220785a.3.1797586471002;
        Fri, 18 Dec 2026 01:34:31 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56c77fb58esm28804966b.47.2026.12.18.01.34.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 01:34:30 -0800 (PST)
Message-ID: <3d3f0b68-47b1-47eb-8021-20d9853f9553@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 10:34:27 +0100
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
Subject: Re: [PATCH v5 04/11] thunderbolt: Walk router subtree for
 rpm_complete
To: Chunfeng Yun <chunfeng.yun@mediatek.com>,
        Mika Westerberg <westeri@kernel.org>
Cc: Andreas Noever <andreas.noever@gmail.com>, Sven Peter <sven@kernel.org>,
        Yehezkel Bernat <YehezkelShB@gmail.com>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        linux-kernel@vger.kernel.org, linux-usb@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        linux-mediatek@lists.infradead.org
References: <20261218061406.2269472-1-chunfeng.yun@mediatek.com>
 <20261218061406.2269472-5-chunfeng.yun@mediatek.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218061406.2269472-5-chunfeng.yun@mediatek.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzNyBTYWx0ZWRfX4g8o7VPIWVes
 nmeGeNuMgJGih4cPL7EvHAYG/0X8Jy8hZeouaq6EVH0At2wLSrrZ1KuEVIPWEwxqUA6I4BvxpBR
 ZE98MtO9JZpX05yTTHunDqAkyleJ2VvAgXSr4uly/CacSx6senWBYy0e9VODM0HTsM6jSX/XZKP
 hCzE2a8BlxyiU0XUoFjf3scVvcQuILPW4m8g+AH5ms44M4PfBul5ARmhERloPowuSfIRAueuHgO
 mkRBYXY9BpAHHXsMKjkVDW7TwMdbriTp+h1Zkzj4fjqTE3b96PljzlGQbwajedIWufrIPq2qsa9
 ClHmN1H1N5xz7KKCja2a393RBeOPTsSHrmblnsgXa2Ogc+V87s/Qsc7j2eztcMxTaJJ9/+A6S9t
 d/WtU3Wvi44mGBVZBT57/NAHgbAXMZEMquOeeZorJa/l5kCAJknQt6HlsjJB+y/iT0woH45YkLU
 uzJYRm3NwjnbILUxRXQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzNyBTYWx0ZWRfX5SagxNuN9UqP
 VRMAML1/Ur3JELKcmaYaPO42t9jPdayQD/OssDmm7DQ0iTyiDOUYOQpLgldW9fB7xlmJ8OBAgfN
 K8U40aS5OhFmYFs5syetukejxicoBUc=
X-Proofpoint-ORIG-GUID: 9sPX5fYl6lPe2fNp037OXWK9eZj9R6cC
X-Authority-Analysis: v=2.4 cv=MKT1C8Zl c=1 sm=1 tr=0 ts=6b24fe28 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=mpaa-ttXAAAA:8 a=EUspDBNiAAAA:8 a=PQ7mStBXhqnSbPZw6d8A:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: 9sPX5fYl6lPe2fNp037OXWK9eZj9R6cC
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0 spamscore=0
 clxscore=1015 suspectscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180037

On 12/18/26 7:13 AM, Chunfeng Yun wrote:
> Currently, remove_unplugged_switch() in icm.c traverses all devices on
> the bus using bus_for_each_dev(&tb_bus_type, ...) to signal rpm_complete
> before calling tb_switch_remove().
> 
> This global bus walk has two drawbacks:
> 1. It traverses all devices registered after the switch on the bus rather
>    than specifically targeting the child routers in the subtree being
>    removed.
> 2. It creates a direct dependency on struct bus_type tb_bus_type in
>    icm.c, which would require exporting tb_bus_type when icm.c is
>    modularized into a separate driver.
> 
> Update complete_rpm() in icm.c to recursively traverse child routers
> directly via tb_switch_for_each_port() and tb_port_has_remote(), matching
> the pattern used by icm_unplug_children() and tb_switch_remove().
> 
> This eliminates the bus traversal and drops the tb_bus_type dependency
> from icm.c. In addition, since tb_bus_type is now strictly private to
> the driver, move its declaration from the public
> include/linux/thunderbolt.h to the private tb.h header.
> 
> Signed-off-by: Chunfeng Yun <chunfeng.yun@mediatek.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
