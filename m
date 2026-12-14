Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797240350;
	b=bYhfGYpG5hPjd7sNCxe6M4IMi05Z6NIlw4F2nHoRi3Zcw3JTva4IO5uw6Jv9s0S8CiO3
	 Ja9EtOrGW2Cls11Jta3XkXMUKbXVmfShU+0KHVuQYVTEoJ9hovdPItFVgISnmeOlOT6FQ
	 SNybeu9xFKjWwSRHYk9EFsU0e18yNjJ2qxUP+7Xt/pBDXuqiyn9CX233BOX0iDJ4NvaAt
	 Y9WjiHwXXshkwoXlIXe9CYcIUFx5OBRC8NaICwW9vnN6MK6OZ9s9oUP9Y23xjveFINGGf
	 E0Nd6perNH2q556+zrpfUIlf0QXHjf+NT0b8P0E4I+STiSCIT5PBXUCMdLSE0tZRnSA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797240350;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=bzIyYNvgDMxS3xfkDiEDpVa9r+x0hlAkYtSxX01yZBg=;
	b=xncchZZl/Q3xVBltuVfhWPhjbdqPX09yZ7O/2qcBQnsy2VTuzHSDOKTXpMZy3U8v6lPx
	 5jnaz5db6WqlETdhEw553J5yKWolYvyEf+E1cB1UNpnDPervQTpammWBIuNR+iiOXaoW6
	 nYqjfxDXA2qR+zYWjVBX3tT4dOUJCCfJJEOW+/Qk866aikUB4iioUzm5ya3DxLkIEMKey
	 N2gQt3wx1r7iS8HdaS6d9e8lgznQvvKJ6YJKLtosfdHWdKNfFcF+G20GduNcAJK4GiIzQ
	 iC8z78ldY2kksjgO8BkbknMWizkKuPjTaW+twjEZP8FSNs0r00CpddNaSEZviUyzwww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b0BB++mQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QjdmoQh8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C943C606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:25:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C943C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b0BB++mQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QjdmoQh8
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7UtSk1068733
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:25:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bzIyYNvgDMxS3xfkDiEDpVa9r+x0hlAkYtSxX01yZBg=; b=b0BB++mQIOE4VHUL
	2lQmozicbamjX2pKq72jPvtvZAto/m33yT8484BlIoDrWnOj067Pwk+Y1E/1DHC5
	gvZy5JXVXZLhkadq9+32GYeUhYcBokFtY9zkVkH6E7e80/oaRMuXWJSOdgAPgGRB
	d+4hzFpXvPQHs8pzNdIxV1aWmJjTzgedFu9Ub7yIKCE7CIQGPSxPzkit4bQoFYjU
	i+M6nruvFYt9zDMEPybOtiJ86PGnHzS1j1jIGENO/Fs3z3YoNG228ucbQuxRzaME
	keHdBqaf04adnBE7SeGF81Xq0w+WjphCRQXWYZh5eNYqQidBYCYTXjoeuEZ9OpUV
	8wPawA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgykt5an0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:25:49 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f37c94ceeso495202085a.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 01:25:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797240348; cv=none;
        d=google.com; s=arc-20260327;
        b=SKAru2D5DIHVHQpyXujdS10+YJFjI3C00h31d5LSPr/jvBwYGdAFoJ7Pum8XIl/q2K
         OGbSeKB5oeZ1RY7BkGgtOeecQUCrrE8sB5t/DoX4Nm4niHHf7e7BH5tqQI3MqLYvCOn7
         Qm1AObA4Bko2VLznjjlqL3viRao1UBr5a5Up8/dmxsP1Pf8sDPz6VxACBKkgWQ7rqGg0
         DyOw52ItfMIauKZSDPLpSoCfaQTvXRBdvSQSbZNH9OwXW3Rrnk9LptPS6PNwnu4VSs+f
         Wvwxt1+V1TaFBcbT0I3Qx/Vk0gCP6mYnL63oYtDB+Ath3sT2TZUmSyH9bTBveqfVtHu/
         yi4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bzIyYNvgDMxS3xfkDiEDpVa9r+x0hlAkYtSxX01yZBg=;
        fh=WGE6cXlYXrmbkaeXOuRDzMN6Gbb0XY1FcfL8WlQAXjk=;
        b=P/drpcvXkYEA0QPKQ8n+fUhq29vvvFyXQ/UsgXFODXqGiCEsNSPahH/J2s2G4qYdvL
         0RYdfV3HCwKnnyvHkSR1X7e07BfXROMbWMClrEVlMBQgPwW+tvLVqUsg9/JozjKJha3T
         WDWJSky7amZUXqfSfKgnGdwxDi3x6EQvunhY7HfKl76Gz2Jq5d76pmDKPL5t2O3rSudQ
         YcSDumzSk9F2ciTjxJMox840tCXbUcwdFFeF6YK7FQyejYpW5ZmnIdR7RZ8vScoLiFSu
         7yf/QDxSfQeOAmco+/lWIAUR08meTSqPD11WKRhI2qZJZqYGhSDMGsBIjnie4wSNOfXG
         fbNg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797240348; x=1797845148; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bzIyYNvgDMxS3xfkDiEDpVa9r+x0hlAkYtSxX01yZBg=;
        b=QjdmoQh8l2q46Mf9td4mmAobtxYiy9W1BPEFbsXXOdpHJzYc+NxwIaxkncHrlz01ty
         Pl9jJkYR85Au6atFjKEb0v8rPcCNG1sp4ZXQT5QKKjtpzw7otWV8pTQJhWS+GYXWw4Zp
         Y45pfRQuKZCnnmGQxUNzntZo4pflkQi8teSnDDYYL0N4CiDt6rZUe5VwTZI5TB467983
         aWCLx0iESMbMOOL8L/RYE2zApBQDjclIzn/VSgJpX8/pgj4cWlLbyoH4qXwC6BYsJb9A
         NDyLEW8FcYLSGeDbc6ylpANwjdtxItQvhVUemnXeQ1GLOXD5BVxjXE/yVcCsSQaX5FXM
         t3OA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797240348; x=1797845148;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bzIyYNvgDMxS3xfkDiEDpVa9r+x0hlAkYtSxX01yZBg=;
        b=UK1pZqOrABKru3pDCPmvNYVpKaG+LxlPOvvaQAEyrVSaKKvCXiYqm6vrv7sLXb2lIx
         Y3ZwFtj8NNINJlnCNneLBH0flJO9qCgz3Oh2nKCE659uNvtNWr57bIbEJxjskYssljFo
         GOWkXusW2nHxageSS/zblVHCcCljOJzjm3aVUZn1y/VNMPHYksTAxQermZ60I6I6moj5
         0RQ+IIylfgWSsFDg91ZyQeXP+zofW2gSJ6BT+AGZv4y+ceiE8Sh4j6Z9dYzyULpNg5FG
         cd4SXN/Mv69rsLKZKcWpZffD2Ti8esp9VciSg7db66S8T9YBy82/ZTQyfm24rQCWGF0+
         fSDA==
X-Forwarded-Encrypted: i=1; AL+hErEVeuYWtKGMV7ek2NoC/ROrAPKHJKtdtT1QjwSCxwRng0sLKMxuQtloPBjtrOcGvKn8rI3upbLgUaX1asA=@vger.kernel.org
X-Gm-Message-State: APuU4Z89F2pz7aqHTqCousOr8qC4SocEkj1Da0E85Gi1HrgPrlk0y/jf
	9DJige7oTzNe02noPGYcc7nau3evqJY0Cww7EzYtY53UF5qte9rYYW7QWTn64LWW3G5PyIBVlzJ
	CiGxiynHv4Gx9e2sm93mmkXCUP62P84jedxaUS/Ds7rj2bjLoPG/YohE8zR0Q8lony/xTm5EXkB
	n+hyYOnMJN11qzKg2U/sHdn4BAVWf+FYgqUM5gyJ/8lg==
X-Gm-Gg: AZFdTZcLwlcOrMxFlFBEEA69N055LFMDH3j7zzcQuVpbFbOUZ2J39W7EcGtAPB6gR2y
	sSbnsiJBO6kJQLrZrsv2lvtZNtvnj67ipvCPSdZ076XEYU0MdALLXynKx6pZDEL7ONnyUBVYYSr
	IDTpjWw8PmkDoJCuvkzpP5bPNGtJIpRDOvQexWWOtrXmKqDFAzV6GWYbr7y6mp0zBoGZaa3df9F
	S3dO0Zkf6zLpBbq2dWRtYCW0+XmWksDuOnDX03KmsmyuWkE6ZtVRpeStmqPdUIrLWmsssGw/N4G
	ks0GINv8ink7jJGbd6CIYNc6QxBXzRMOM2mOOKo=
X-Received: by 2002:a05:620a:25cf:b0:93c:d209:4ea1 with SMTP id af79cd13be357-94af85e8966mr1293367985a.24.1797240347954;
        Mon, 14 Dec 2026 01:25:47 -0800 (PST)
X-Received: by 2002:a05:620a:25cf:b0:93c:d209:4ea1 with SMTP id
 af79cd13be357-94af85e8966mr1293365185a.24.1797240347565; Mon, 14 Dec 2026
 01:25:47 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213-contig-buf-fix-v2-1-cf293a717e6e@kernel.org> <e4b7c2a5-f872-4743-85b1-81b39fdb09ec@oss.qualcomm.com>
In-Reply-To: <e4b7c2a5-f872-4743-85b1-81b39fdb09ec@oss.qualcomm.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 10:25:34 +0100
X-Gm-Features: Aa3M54p_5oemJc7LuCpMMvBYHkhUDTGPlmdVgXrhn7APxKQP6AqaejzRKzMt7zw
Message-ID: <CAFEp6-0HK3VXQp2BFNQsYXyJKyRf5Rbjz6k4Oe5+VLr2+X4now@mail.gmail.com>
Subject: Re: [PATCH v2] media: qcom: camss: Revert to using sg buffers when
 IOMMU is available
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: bod@kernel.org, "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Allan Siriani <allan@fatecpompeia.edu.br>, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        David Heidelberg <david@ixit.cz>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=Zs14uN7G c=1 sm=1 tr=0 ts=6b1fb61d cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=KKAkSRfTAAAA:8
 a=HtVphOfzkCW6XcmvQmYA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzNyBTYWx0ZWRfXyMSJ3RPbE/Dq
 TsChTWaToo4Ffb+faC2vSlhQQrxHmMVs7Nz2DNAPruU82mlQv6GisZ6U2dNBHMFjucrcWHj8AFq
 xC7/aMdjVzjN/YYpg+jnNaXNGAL4HzE+0qGjKfl5uMDpARrd+sNbfa3GigyN8zBSQEZu7nvt8KA
 jo7yOT62iCFUj0D/2qMRswaSLqmvzcDmPDWHJIqEx2lCXn5686DC8uNuGf8BRaiT9kyfOhgcBk6
 hkFERePQkwx7JnaQRmar3C0qTxcGEd1dzhp4w3sqeFJrT35de3wkQFBf4hqs9LxMqL9Qrmk4lhQ
 mFaJfsrRvxyOD1P9uux6NxWQmPOcUTcaVCQBxVK5gZiF+D1omB0sBVIJ8ZCqGGYszmCXoMqk5CB
 eZRbNvhC5uHZ6o0bCqlMkIhwespMPN6jrvi/u7zV+qAgL3U0oK0apE/8DqksJ0mtFe8ZrnNJoKL
 Kb4nnN9zoT/KEFNzaiA==
X-Proofpoint-GUID: J4YyD-uNyhoa4EDf-60RCkultBMRwKkw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzNyBTYWx0ZWRfXwxqHSKGHqhz9
 vckOYVvPyE55HgQiHbhtbV83XOVYHzVx0my2+X9XUeGE7uO2Bevk9UTINzw1yxkocd7YmRQBJEe
 EC2dLNXn2uatZs4KP0H+z7NkZt7236Y=
X-Proofpoint-ORIG-GUID: J4YyD-uNyhoa4EDf-60RCkultBMRwKkw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0 malwarescore=0
 priorityscore=1501 spamscore=0 bulkscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140037

Hi Konrad,

On Mon, Dec 14, 2026 at 10:03=E2=80=AFAM Konrad Dybcio
<konrad.dybcio@oss.qualcomm.com> wrote:
>
> On 12/13/26 6:11 PM, bod@kernel.org wrote:
> > From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
> >
> > A previous commit moved all of CAMSS buffers to use contiguous buffers.
> > This was done because on systems without IOMMU we need to guarantee tha=
t
> > addresses supplied to the upstream writing bus-master are physically
> > contiguous.
>
> https://lore.kernel.org/linux-arm-msm/2c31e18b-18a6-48f5-b892-b343f47907a=
7@oss.qualcomm.com/
>
> I would still like to get an answer here.. it smells fishy that we
> would have ever needed the cont buffer support in the first place

Because the CAMSS write engine is programmed with a single base address,
so each buffer must be one contiguous DMA range, with or without an
IOMMU. The hardware has no scatter-gather support builtin.

vb2_dma_contig_memops is normally exactly what we need, it guarantees
one contiguous DMA range and leaves the physical layout to the DMA/IOMMU
layer (physically contiguous without an IOMMU, IOVA-contiguous with one).
vb2 allocator sits above that layer, so the driver should just state its
requirement, a contiguous DMA range, and not care how it is met.

Regards,
Loic
