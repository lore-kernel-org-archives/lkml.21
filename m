Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247403;
	b=J17og7KoOSF6q8oT52HbxEDpI9TxtAZcshkwbWdWY7Sb266M0HGnPpREhz8BXAH6X4bg
	 0wG2BGPuA5IwQjb4YiU8xximc/y0ixTmVrpSj//L226L/9s4oiNYwonrVe86emo/7kHYJ
	 jMGojOiedLNuPgornvz2+kbRU1Fce/Y7URZSX+yCTnge8A4PjcrVxio2ev0oQ8QtSskk8
	 OnKhS3piKwSgCjlSGHgvr1lqlAxmXpoSQcIMEDGL2+iaj2fGmLBjOi2AZxlXzWzsBYHXY
	 jiSKtSdHud4wiUtMNALLBjRTo+/2FjmhdDvo8qBN2rYdFzTJC7utUQm/3V6sQU0DelA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247403;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=x/0loSfAWr7Ga3btPJ7CY36/rFxxhnuqrlOufcLKbt4=;
	b=wAclG8nd5TLsAfAq0Kw9N3Ld0IC/ySDUIZ4ehZ1kI4NyXWCt4zW6XY+wdo849x4+bZWG
	 38qJSJe7Y3dg74gfXk59ThPizpJwMSWrAOpNsXUPFNMWLiwDeInfXJyyNc/MGEEEWMC8P
	 cHjJ2QqybTW3eWOKgavcZ0MRZLypknP50FqqCpnzaPgvfWLRCKE3wcGTW2/5n9WT1zmpm
	 zraZ238SoLpw1UNWdgfek6GtVVL4HrsZovTrafkvx7bV8Lourl/uVD8KF3LpJkuFpwNyb
	 ocq8R8fLef+OR6ZrK2Bx5dyGmNvtk0u/Wy/2HC7xkzUAH2bu4pvax+5TC6hhT5VKv5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DrAtRXrG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HLtM3M4d;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C917A606A688
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:23:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C917A606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DrAtRXrG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HLtM3M4d
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHEoE1586987
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:23:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=x/0loSfAWr7Ga3btPJ7CY36/
	rFxxhnuqrlOufcLKbt4=; b=DrAtRXrGR1rt3HNUXKFQhz9wQTujOXTsLkGZzW0n
	bdVr6/O1SS+OT0qiT4/7J7z1z659xSzTKdHN2L+FWdt/iOo5Iv5b9UCE0w3+6nwp
	/3BoqEXyb7bcYjgWCicn7vQyT9k+jsjE2umAUZrHbXj54/ot4zE+mmU4eUicoJec
	pEEWRyV0Le1W3bzWxz3T7kHgnsUBalhoXGC7FRcPxZOZntxrjA0Dmb7xSLl1ycjJ
	4fcx80AioYrEq5mIirzNvI+p0gC4kzUEZLTfsxfgZqM7aTkwqiMJ40tzHLEO0Y1B
	iaQxVD2x6pF0v7Bzl2XobUtwC3PI1ksQ/JDXMmEHMQrvTQ==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jje988ae0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:23:22 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b6202bd4a2so301906c88.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 03:23:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797247401; x=1797852201; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=x/0loSfAWr7Ga3btPJ7CY36/rFxxhnuqrlOufcLKbt4=;
        b=HLtM3M4d9U87Sc7AL4OZWZI9RtxO1HaEshd4xSM0lOL75aq2kg2aFgKjMeYTdRzLPD
         B+1xB7vG3gaAQvYXLCXUxAOvOy4KI3r9aj6jj9n1ACy/VY13Ax4PVMl9flNhSwi4xV2I
         SLT5PAWG3BrgpXFSxPxkaARktTR0NQU6T4NHurNiD8YS6JhNTnOz3iD0QVZVK9F2n8Cv
         jS7UgAMNfcARyUwwtfaqpJOb7NiEDL/nSrcNxRJRjTsunTAUP46vSkD8zUU2wfVD7y2k
         ugTDxiDLI+8Dw3YRJTPXsHII0TuEAes0XjA1TRV1PVuZeoXcv7VExuJueORqSi6xlVgf
         TzQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247401; x=1797852201;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x/0loSfAWr7Ga3btPJ7CY36/rFxxhnuqrlOufcLKbt4=;
        b=nfVPYQ0mDE0BnWkPtG0Vr0scWzjYQohKkmYM69fzzE8IclGBCU6tQkOy/ql6uR1a1G
         QoxESkxbWF5GA38cmVrKCTlOEjC14B1KLVtfQNcqWEGn6O0DO9VuWZ6VhJb9921GzIuu
         WBU8NVnuk8Q1Z3Iaas2gXGmAxUfO1H3mRN1wZq8Fmhx2FrWAJ58RDZ37c6uMsJunGyIm
         vWYyxMcasPXsU8HSwuXz7omOemzUCuDz64CoEORKhhw4GtPRt50Ztn3geL+nROWUTx0m
         X6Q/kENrarqhfx6Hwqpj8XTsTZB2X3LAiVNd7gpmKXhz7dcSkIWJPSzVO7km4xDuLpUx
         QR6g==
X-Forwarded-Encrypted: i=1; AL+hErGDiMmF1Ks5dZmQzAjp4zyI6ne4CpToqlYDPQgc0Nb/QzItOKBWxW4GjbuKgQUUf1FMU22QrLUp22OAbwQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9wLr0SO7q/+GdO9sw2GZcluzrCBbJchGENCionrhYe1EFagKko
	RvbLupZLhOWfZV38Fdcx5eQ34SQAzeWAlXpYN0/hUjXxxAuzarujsQezO38vKfVc40G4O92x6oF
	bAtxrOFDWOluK22XzdQk9J19AAh02MEYZuoh/AriKt82tMilFFwKLw3mJogJW5M8WetM=
X-Gm-Gg: AZFdTZe/w5zGZUej9PqftVgcRP2pR+StbIvDl9l06TA4DCM3dA43x5uoiNstJj0Fjmu
	odpMj0Wtu5xoVnJZsbQ4jI/la0EvZUp/eZsF6S0X1hWo87G+Ttuye3ae15FCg3+LzbWB87RwOyR
	Y5Fi2qSHyMEl7sP3XPYVCF2p4FyhMuQvJLkIpWvofG9DrSo/8JEEjCjABdAybPYc8NaVuF7cFLW
	V2t8+5X3UZaGM22jYQoAslv+d8LMjXWUZdqPKfm4B8bDlLnwcB8TGqnxGscg4WlnE+hYt7b11QI
	7tj/TZZpxMrw5OY8/9GViL1wf1zHAU8EH4aLZw7RvHU6uxZrk7Zyrvj5EEB+OR51xED1Mk+KydU
	3HGnZwfkyUCMLIf3x6IyaYvSagfF23BLtezPPnWYhI1oLogXNgbumeYNJP422Mv54/50Tf6DDSa
	Vw5BQO4vQeS41oWvAJFol5O6/92w==
X-Received: by 2002:a05:701b:2714:b0:1b5:3aca:8116 with SMTP id a92af1059eb24-1b621bea8efmr5380677c88.33.1797247401300;
        Mon, 14 Dec 2026 03:23:21 -0800 (PST)
X-Received: by 2002:a05:701b:2714:b0:1b5:3aca:8116 with SMTP id a92af1059eb24-1b621bea8efmr5380655c88.33.1797247400762;
        Mon, 14 Dec 2026 03:23:20 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b62b65aac5sm16167709c88.13.2026.12.14.03.23.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:23:20 -0800 (PST)
Date: Mon, 14 Dec 2026 19:23:14 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Cc: Srinivas Kandagatla <srini@kernel.org>, Mark Brown <broonie@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>,
        Mohit Sharma <mohit.sharma@oss.qualcomm.com>,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/3] ASoC: qcom: qdsp6: Fix audio after an ADSP restart
Message-ID: <ax_RoqbZw2q3xZCD@QCOM-aGQu4IUr3Y>
References: <20261130075333.43354-1-shengchao.guo@oss.qualcomm.com>
 <52d7d6ab-bb67-48b3-ae13-8805f7ad7442@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <52d7d6ab-bb67-48b3-ae13-8805f7ad7442@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=b9gncdGx c=1 sm=1 tr=0 ts=6b1fd1aa cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=6zBJhyfXIibcc50BfzkA:9
 a=CjuIK1q_8ugA:10 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-GUID: VwgV9GO5z7YaWAW-XgaV9I72MovUZjSh
X-Proofpoint-ORIG-GUID: VwgV9GO5z7YaWAW-XgaV9I72MovUZjSh
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0NSBTYWx0ZWRfXwEAPq08l4QXr
 rPDSfAagQDA3GQrt+OqZKvpjYXffga72A5LJb0vHA/TcSOKX94KtK6pCJxB0MXWNiilwVlitBlh
 yCNl0RWvWIagDUDPVh9u1qT/bXw9U/M23Lw5s0bpfNxZ43K6yiEX58RzP9k3HCWrdjoH6eJb8al
 pCe5qnRzCOg/L4Fhv9RpyX2sBXUKt6en4PotYLSJOLEiyRElFpYRQf4V0ecAfeWdXPUBQEs4uMZ
 CIRB7BDjIzcFqP/S5X+jXrolqX30GsqkWLvBF4ojtZd269/pctmFxMRwb2NLvhpcz7gWYYK3qvA
 O1eqeWAmkgU8psglD/5kgsXsnZyy8S1926NYG5F0tvCqZw4r10eR3Cru3rH6ElSA7Xf65vsRx4J
 ew+OKD/XqiycwWz1btygvJparXlFqSZWFZ5fcv4Fc1r1YaZ21AaThKAOFqz5IjAQxNwmn0plWlx
 tIrvxZBFoRLD7m8HXhQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0NSBTYWx0ZWRfXwnBbceEpwTX2
 e1M0r4gOd56skt7lthJZQTN2KhFTs55TdYPzFrC0iRnb4QhowmBW2qfkOPSFLGYWYlFpgxwFNzy
 NeSpRRBuNFJnLUHggGVw7AZoA69y+TI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 bulkscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140045

On Tue, Dec 01, 2026 at 05:34:43PM +0000, Srinivas Kandagatla wrote:
> On 11/30/26 7:53 AM, Shawn Guo wrote:
> > On Qualcomm Nord, audio does not come back after an ADSP restart
> > (echo stop/start > /sys/class/remoteproc/remoteproc0/state). There are
> > two separate problems:
> > 
> Thanks Shawn for the patchset,
> 
> I tried it on my Glymur CRD, i get errors, are you not hitting similar
> errors? Are you using any other patches along with this series?

Sorry, Srini! I should have mentioned it in the cover letter that
the series was tested on Nord with Mohit's series [1]. The patch
1/2 already landed linux-next weeks ago. And 2/2 was superseded by
Lorenzo's version [2] which has just been applied by Bjorn.

Due to that fastrpc on is kinda broken on linux-next, you may need my
fastrpc fixes [3] to test ADSP stop/start on linux-next today.

Shawn

[1] https://lore.kernel.org/all/20261022144130.2443667-1-mohit.sharma@oss.qualcomm.com/
[2] https://lore.kernel.org/all/20261213-apr-gpr-callback-races-v1-0-64cd546c3a65@gmail.com/
[3] https://lore.kernel.org/all/20261213144138.99522-1-shengchao.guo@oss.qualcomm.com/
