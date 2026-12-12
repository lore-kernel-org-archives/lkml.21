Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797111054;
	b=q9m8G8xMjNd2C+zmKmEUWyXhd3Nil1bGoxPm50Yh0JZLqu8xD6HMf2QZ0GwDbYt3CUYh
	 4zIZ/sAa8KBkYoBoiKjW7z4+SuYEiuT9YbPa7UFolDmmY4X4ja5MKQOTj1vjOW8AGbe1+
	 Id9PQMLxkN28zwIylvfR1eGXsIosvD5XwOUkEdWRh4ZDStMdtErqCT6vxuLV4tAYuM0ta
	 E29FlgqeT5xQlKsUTBcXsIlOH4YLWHCKPo3gtdrCX6ADZ85XNUc4GGe95mpt4Yy4l4Jmv
	 /BvnvVHrzFxJW4g9ezJw5o/njtlEOfJZCrdJW9/ug1X1SLhc6t7kD37Woxz429YYsZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797111054;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=7OpmNdCMmu7tlMoet4JK9rLsgE6Aq3R69IjYihC9TVQ=;
	b=JeMQqjNglmsqcTAv/6nCJxmWA32a55vRAazboY+zWTk0HDFSdfL1jcw8HGmGWOEtov2E
	 1c8qg8nWTg5NQ80PiUxK+dvS3S79o5yHpxWn4Rv7KSb3U/W9fYe+VkC0oqDQeU0mnYffe
	 LR16MUhlDOYt3+DNVlBsx3qiGa8DGOUIQfzEsL9/bRAlCSNt0sbRn2BjieBjJGgf68R16
	 sWQEnT5YcJ5RzXhkQreHWOSdl/3G58AaSdQsPUWwyq/LzOJKy84sTXwsu+DExMgfNqHee
	 cy5wxMMu7Dmcdm6hFcCNbG/44+ncsxx15VJIK1zjPu7Jce6eYTQkbSw3z7Y1Tk1CPKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=g0oE62ha;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RXeL9cD5;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 320CE606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 21:30:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 320CE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=g0oE62ha;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RXeL9cD5
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaoS04141088
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 21:30:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7OpmNdCMmu7tlMoet4JK9rLsgE6Aq3R69IjYihC9TVQ=; b=g0oE62haiSoG/hUb
	C0dI4Ty3gsBO+dL6WiNWLS5cqNzwnaQkRAQPYj9lhLHibSSEe/CqPoKKe/4IWkVb
	t4mpH50qGfDYNOwEzkoAVJfEQ00eZaAzfm+lrQvl9xUK2LU9e7e9DlurWauqYy/Y
	UY7MdTKm8XMn6v72i9tJFf6YPmm8rFHHlL42Fy5EQqIjJ8gCydcTudOq6xUm732X
	yUQVHB754hA/X6c8j7uxFp5FyN/0d+NoQfeBNDVvWSwfkmXOsyGjvGaIakSx/wxO
	MjlQ5/YZ0rugCeNoyBbxgwLS+9ogkmMe9kRj5jTsulIm9SXQqvLIO058wn7x5QVB
	VZ9DkQ==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyj31fqf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 21:30:53 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5ffcf15feso1822651c88.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 13:30:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797111053; x=1797715853; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7OpmNdCMmu7tlMoet4JK9rLsgE6Aq3R69IjYihC9TVQ=;
        b=RXeL9cD58HYyGAI6DcyW8sePIZJGnFDZMns7QL3kgVCeQ/UhA3wVTRI0OVXrt1IUga
         WkBykF8uHlcrQ10xQYzzVHr3/68ZG/+Hv8N6ZkLoGDJkVpMyP58YzGtuyhennCrHGSo/
         Z+ax0i3BnB3LGlF9wdttK61Y8J1VBi7TLL1bS/0ri4TGyB4bU+bRgddo6EUnAm62+Gca
         tpC1nGNq58X7rF1xUZcaIupwjhlQoOmhQIorcTk+UVkmBCB//vcgOz34GxxeX7lhb9g+
         0uzJ3ku9BAYn3SDo9xZRxCHE/Axv9Cau7BvyoBjBUQPI1H4Q1NcgpIrMMPJbx5hh47/J
         eD2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797111053; x=1797715853;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7OpmNdCMmu7tlMoet4JK9rLsgE6Aq3R69IjYihC9TVQ=;
        b=sX8VOHdxrw+dMqvVpcj1nLPzLnDl4s0kFoLNVyVrHaO3M4ApCjoqacvMSxsdATzLyV
         wOo7a8dWRkDangTb4nUQ1L/mLqhdK63VWhX66PChs92jiXtverfgDPAreWHE3dUuMFBv
         JrqqMUm2hJCIVKdaEVxS7BV5zl4mqnpm6biRiwXxfskq/geqLyd0LN6Bo34uomtVsHcz
         lFQLHLmWk5mcws//8FA8+QqNkccXptX9k7vNzTQKaDbsjEXBu1XPEYYucEnHTnRxXpB8
         7o5LTCWcOELnarIcnFzLJwczhO/DHAh+gyw5ejrlaR9j7HahCIunk2Q5mLiC7qT9FCVf
         msTQ==
X-Forwarded-Encrypted: i=1; AL+hErFXniqYayozd2SgA3nYfcTF7SrdlXMi4U6WXi30/4qSo65DFIWMpBPNGzw1qHzJWT44qftJSOdj5/Btxw0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9MbDuulLXNcdjBAdJ9i03iufCK1kBkAPkoN25FMDYe0vhOIMKZ
	Ey/W/xGcmInWJUQmrzS6xnmE3BNreGo8AdQuSjsj55VbA3sH0xS+dx1rrLwiueOzwd3fDbJaYM6
	5/WfLhzU8mgx2sG5SrHManvj9mpnQazNw3uztxKlLEnAqhgNMoR1XzXEgsM/5ttPM3vw=
X-Gm-Gg: AZFdTZdEFk5YjSnxrPpU9uFdOF3GgRL/8xxZDxUBLlZOYltoJtn7sUHK+c+9vmMNM2P
	vhWHOirthap/Xk5cEu3ASFfxHv2hVDMTON4Qc5aGNYy5gB2mFiEp0fFwhtdwLzaNgpZITGVdmGC
	KR6jlqhZBJ5st5N818r1GVsZzNmenIZz23XNkJeP5YP/uFWNS37xpu5+/wjGu5b3VF4Ubbv9pmv
	wcKo7QFGiM2neAum4RaU8vG3WxmexFe5kqDxu3y7l3U9WtXbqNyueNJPKCbKa4m2UnHTPtsKxmm
	iT3gv7pFMvxIkqFyBN6xQqs6/tKLeDlv4U3LqxKA8Q6fYNCpr4NoL/N4U2O89j1lgb8ncyiqDWL
	cqtFgy4pP6vivjpsV1Hj4iZ0wmeFy21bEZiXt7iL4rz3RU4+ACo/4j+fK3RFpEYCz52QmEaGX80
	udHSygVNbYUrxmIIW2h+XBxjY=
X-Received: by 2002:a05:7022:b198:20b0:143:3c9f:10a6 with SMTP id a92af1059eb24-1b621a3cd69mr1702382c88.4.1797111052531;
        Sat, 12 Dec 2026 13:30:52 -0800 (PST)
X-Received: by 2002:a05:7022:b198:20b0:143:3c9f:10a6 with SMTP id a92af1059eb24-1b621a3cd69mr1702365c88.4.1797111052001;
        Sat, 12 Dec 2026 13:30:52 -0800 (PST)
Received: from [10.226.59.182] (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b62212227dsm9519486c88.4.2026.12.12.13.30.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 13:30:51 -0800 (PST)
Message-ID: <a6b7ddb8-49e9-49d4-8d57-de7985258e31@oss.qualcomm.com>
Date: Sat, 12 Dec 2026 14:30:50 -0700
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
Subject: Re: [PATCH drm-misc-fixes] accel/qaic: Use
 dma_buf_{map,unmap}_attachment_unlocked()
To: Li Sheng <wirsbf@gmail.com>, carl.vanderlip@oss.qualcomm.com,
        ogabbay@kernel.org
Cc: dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261206031632.531961-1-wirsbf@gmail.com>
Content-Language: en-US
From: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
In-Reply-To: <20261206031632.531961-1-wirsbf@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: QjrabTKkJmJ3op3S3Juf8iaYIHrO64LB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA4NSBTYWx0ZWRfX+GuWn46mcxOt
 X9WrQVx85pTn8sgwgi9SZ33vt6eHzIPW1qPqWFHFHI0KXLOi2jx8ZCCno/KDzA/vP2CXUyUtsGf
 /xReafpSjSnF8zikuGtcgbx+XtVPBfJ2QUuCWOQ13U/Uu+coUttQTrN9XszTQl/q9EHmGnquxu3
 oOLy320PqH2/EYKpCEEzBkSDl5JQBf6KfJwA1fkC9gTqoqs8SViaHU8xgkwWMJjnA60V6MEcbYy
 rnp7Fvdw2/UPoZxcu7GyHs4AjS1n5CvzzOFVKo081WR+/mO5pPnMEFelijFAOVDihB5K16siCxq
 FxtGjDIqufqPlSl5X5axEUZTqzTH+qcS+iFohFoXMhZyDcprV+j5IvOvaa8HtuMzGkcNfd8WFus
 1rSE0PJ/egbHBsxqtu4BgsPU/hGy4EyZzTN1FvoczWw1d4YDMMzF0MsIUgFTT+1fwuCANpZdTnu
 /J/+4o4GFY5JW+/wvOA==
X-Authority-Analysis: v=2.4 cv=M4HYuCws c=1 sm=1 tr=0 ts=6b1dbd0d cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=pNuz0br_H15m1eeQ-OUA:9 a=QEXdDO2ut3YA:10
 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA4NSBTYWx0ZWRfX9XXXOihN7Er3
 MWKGYvl03fPvXyBoBYmyhjJhN/WgIPjyy5hfcQuJUZh8cSmLbydeIhSVUFTukNsT9EJztAcrB1B
 EZa5MmMWNYL/49uGvUVyQl0oEMK9AKk=
X-Proofpoint-ORIG-GUID: QjrabTKkJmJ3op3S3Juf8iaYIHrO64LB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 phishscore=0
 adultscore=0 impostorscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612120085

On 12/5/2026 8:16 PM, Li Sheng wrote:
> qaic_prepare_import_bo() and qaic_unprepare_import_bo() call
> dma_buf_map_attachment() and dma_buf_unmap_attachment() without holding
> the dma_buf reservation lock. Since commit 47e982d5195d ("dma-buf: Move
> dma_buf_map_attachment() to dynamic locking specification"), both helpers
> assert dma_resv_assert_held(attach->dmabuf->resv). Calling them unlocked
> triggers lockdep warnings and risks racing with dynamic dma-buf exporters
> during buffer migration or teardown.
> 
> All callers (qaic_attach_slice_bo_ioctl(), qaic_detach_slice_bo_ioctl(),
> and release_dbc()) execute in sleepable context without holding spinlocks
> or the dma_buf reservation lock. Switch both call sites to
> dma_buf_map_attachment_unlocked() and dma_buf_unmap_attachment_unlocked().
> 
> Compile-tested only (no QAIC hardware available).
> 
> Fixes: ff13be830333 ("accel/qaic: Add datapath")
> Cc: stable@vger.kernel.org
> Signed-off-by: Li Sheng <wirsbf@gmail.com>
This is a duplicate of [PATCH v2] accel/qaic: hold dma_resv lock when 
mapping imported buffers

-Jeff
