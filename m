Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797483527;
	b=Oc5v/RZaVuwiK3VhfD093/rfeutlgMxG+jKudj2FdYwOYZc5UyNG/abullhARs5YNZ4R
	 EWpVzb8bCYK3/tLNvsfDq8ZmPMm6RCEvVzGsyGG97j2e0c5yUrxsxhU+v9G57LoTyK7ay
	 VXc+blA8Sb+Ud1GLtg0E15Lf5vP3CC3cfD4rUWTkNiV3ZClBaJTNOnvXnJ/Xligv8yV6o
	 GiU407gA5w+Ii7/s6jXqrN5Zm1uWC4Yoahus1tKV4LwlvvNxJEe+DimfuURCa5jrCWAym
	 xzXC5l1uvDFyz8BdzjqpcwtWXVHMpe3wJp5CnbVRkeFYQmEj1/bcKk/ABRWCYidZYjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797483527;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cvN+u3ApqDSXSC3TfC1gAmrrdoaLj4sRu0XdBqA7xdY=;
	b=ZhArZ2Hj2XRe5v1WDVNIN3RZFcHvnLvyulcxpJPfgMH3KfszF4LB9AG4ubt3lkLKAjOD
	 Z9E/uTcJWF5SF0hJ7vm4JevZa0nlLfufrdYotUkH+fLX8/ZiIehapd8fXVp7EgjGAdueV
	 MtATaziFSQcG6Frn/skfOnHxFORbTdSzigFWFsjWSEVFWf6BEjq7hiaECDsFbFXn51E+3
	 3+D2nHfOHtJe8l79VubPy5jc8g5uGZjQufJp5D3QNiXru3Ojt8FBa2r4tsTpFhqIjmeLm
	 em2Lf3DOrVluECHdnGxZj3GKg3dp24WUcLxR+IMYDyovbOgHheVKXUsrkaCi3HnQmZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Vaz5BJ1Y;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ipaxGrqM;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D728B606A320
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 04:58:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D728B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Vaz5BJ1Y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ipaxGrqM
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3auJr1317702
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 04:58:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cvN+u3ApqDSXSC3TfC1gAmrrdoaLj4sRu0XdBqA7xdY=; b=Vaz5BJ1Y75AUlrM+
	o2wRTnGkYK9NZS577lEo35UEd3VgU9wQIfIfyCrFIhRiyfr9/iyCDlekQex2+Jyk
	SXIMDHZ3m82nKqfD901+mGfIlgjdCPa89OLRE52LTIDtsfHM1a1de2XQeAwnh+K2
	UbXyeYoMnViSb0Dn8hKSROXD3TprlKUaegdHvQfkWluzUKBr7LYSQSIAKj/IOefx
	P6g0ywGwhy8PGLEzOXhJKF6KAV+J0ysRE+abJcwBAsRK+tID+ePJMjzDvIjOEWV3
	jvcBdbFRQpVRJldZxgONCi5vbTRkbQqSAls/dIdbfw+aRpEK5JpQq+kEQibNOX7k
	vIWKCQ==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm51cgx4d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 04:58:46 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cd65070d3feso235582a12.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 20:58:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797483525; x=1798088325; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cvN+u3ApqDSXSC3TfC1gAmrrdoaLj4sRu0XdBqA7xdY=;
        b=ipaxGrqMG63+K3d01LglOeT1v69f3PFClTiLOhArEGyD4gJr+XG/FMYI8QR2kOVWvA
         c8wdSxKdANwgCB0H4GLN+sUx74pLP89vkdpgmlEyz7JyGumWAeDgTtMgmQfJkI0YUuTb
         og3Qd43l6FylzclTH4PiTmtcD2D8nVTz4l8M5U3mpu5fdme1rUGxyKJgLmiQ1gAynfmI
         ygAhDPSatcolp7H1CUE9JPDj+MnjanRuCg46gZTpuN1qa6ETjff9qn52Z2NQGd/h9N0V
         UqC7Ytlm+xw18fLJHgF22nUU/+DkvrueAqXPqDKBWdJTWQ+AMCbZLwmZZVn417wHv63W
         JXVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797483525; x=1798088325;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cvN+u3ApqDSXSC3TfC1gAmrrdoaLj4sRu0XdBqA7xdY=;
        b=lVEvWmWoeE0rcQkKO3xDrS+M5+VugbhruVLDisYRaz/VBJaTI4Bs1Cv5xgWCW79LbO
         +OMRKNGBghuNKuUmgG0ZFkCyAnH+NPhBT14Hbmtzj3o2dpwzDwBcf6GLNnGn6D9Eyd5L
         3Ec//Sqj+xe3pme4Lss/YaCAYW+u2CpiP+7NQFG+KkamTmfy11e930QsZfnxpOogg74D
         hr97KrGjDjCayqxsvE8DJlZ/N1HBazGVUq0zjlROvlUk3ygi26uyXhKJv5lAkRnLXJrC
         yL7LHjZ6TDUk5v7JbILMksAWCCBt8yWxUUJX7lKPdrNPo/rEBkUYtkKpbJKvRmwRWqgm
         u2EQ==
X-Forwarded-Encrypted: i=1; AL+hErHZcXSfu4IcxPFp2QUilgrW8McaF6wCuIQvDQGd1TVdxNt/GnH4ssVchCNjpWGnuxiTJSVOcd7JnTNCoyE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEf5YdvLDFEt/wd36kdCmyJYqYHZgdgbEDXOSSOHbCip+isv1Ap
	14uXEX0joY2GJIV1PJQDrRqzqqydZW+dgN74qprBVvjqrASQJIrSnk95C9aWegKYpp0y83yuoDh
	W4HMAaUvYmlfrHnB705d6pBm8QdqbhIw15TlWw0w8Y5SsvKPTcHnCWPcHhAuevnU+ya4=
X-Gm-Gg: AZFdTZctF3Ak+3TbTLgBxseLaUn48m7LFFbRS1zC5xDg62IA/L+xjAp3adNMo6N2HJj
	xwHQOp89I15lpf2PJMmsg50/tTGKgJ+Ie/MlgVfqI+2wetn7uRZudFdiXJ2rjeOxSFfTVck6eQd
	jP4X9ot7F5oGyjQMuKRTgq9ZPnDeeQbDWE8vwawwdAWVQTo+GipH+JfGwZjD9tjmeg9V9K02kYl
	1yY+eenY7KE5XCuKEANixXckLiZZfW1JXdzEt3xTHqNwaVD67mHChGh5ztWyyIHqovLFfCLesGC
	nJAo1/M5ECcQ1eAtjSoG5cIu4FWA8GarPZzOatK7gWtcaRIZ6BBGdoFSDl1HmcrKHaxDqPnC4VF
	CZM90tqQAxlZNkPyBUqK29YLDNsPzQpF77KSIJbU0uyTFmO/BE/533F5mENvr0P0lsokDCmbq5r
	/cKgj+p5/klaKHox99
X-Received: by 2002:a05:6a20:10f4:b0:423:986c:2aa3 with SMTP id adf61e73a8af0-429e5fd54a6mr672226637.4.1797483525296;
        Wed, 16 Dec 2026 20:58:45 -0800 (PST)
X-Received: by 2002:a05:6a20:10f4:b0:423:986c:2aa3 with SMTP id adf61e73a8af0-429e5fd54a6mr672209637.4.1797483524811;
        Wed, 16 Dec 2026 20:58:44 -0800 (PST)
Received: from [10.218.42.145] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3e6d5786dsm3260156a12.6.2026.12.16.20.58.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 20:58:44 -0800 (PST)
Message-ID: <10e4cf6a-cd88-4b8a-8c19-63938535829c@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 10:28:40 +0530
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
Subject: Re: [PATCH] bus: mhi: host: pci_generic: free saved PCI state on
 error and removal
To: Xincheng Wang <26031212453@stu.xidian.edu.cn>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: Jeff Hugo <jeff.hugo@oss.qualcomm.com>, mhi@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Bin Yu <byu@xidian.edu.cn>
References: <20261216114735.115062-1-26031212453@stu.xidian.edu.cn>
 <816485a7-5705-4a8f-9817-c91e2e8daf11@oss.qualcomm.com>
 <20261217045157.134246-1-26031212453@stu.xidian.edu.cn>
Content-Language: en-US
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
In-Reply-To: <20261217045157.134246-1-26031212453@stu.xidian.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAxOSBTYWx0ZWRfXzmL+03MdPYeH
 b2BcXXDu8RONEvzvQrdcWIKWPkZ6n7cCNXBWCKdNlvXuLQkqAzb2nipZvftqsvxf6zxd8ERaNZQ
 D9bdBvi1suPJIRzTARWnol+14eqR01c=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAxOSBTYWx0ZWRfX0OHeYQWu0ubH
 WtxtG5Fum2js+tMWAtMaDzkKZ3izhOAdLhz8sl9ba6CEq2dev6NDta+XfsKZ+spsZzcz1+dGuPw
 gUQUMylTsp/wdgc7yVHxNThpfJ2lepyOvqDexOah7MqNMywhBdHL3TaTkNKQC6Q8TzVgmE9c8a6
 pxTXsT9VL3+2l8WE0mxsTH9/dOYCiseBVp1WP0YgkZXi4iv8xEBVW1EGVYJgOT5MPAm38XYyO0A
 RBq+4RJJyBCZdGAl2oOA8WAn4QBtMhoRMzY2Kg2es1mKaC9v4V7PKprcvqY8fHld66qsz/g2cJK
 PeTPa/I+AsXDbcYKERwGbXOjHA+oGmhApE/E1pfDnWQ4xopbhB1zwauC4sAWdBbD/0UK3m+bgiG
 STz7WnTZ7e+jxx3o27lXHIA2IgqLbvmATQTvUALF/FN+g0ovbpBk2iCH1ZH7tYHWUE8KqmCwUNl
 BlGjrd2OXa3gdmP2WXQ==
X-Proofpoint-ORIG-GUID: lCRS_4ZwKcdHnbRx7Vi-LGfts3aUZHMt
X-Authority-Analysis: v=2.4 cv=IOCXmQvG c=1 sm=1 tr=0 ts=6b236c06 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=z4VyFESXLXqdlsj-eHoA:9 a=QEXdDO2ut3YA:10 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-GUID: lCRS_4ZwKcdHnbRx7Vi-LGfts3aUZHMt
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 adultscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170019



On 12/17/2026 10:21 AM, Xincheng Wang wrote:
> On Wed, Dec 16, 2026 at 06:13:45PM +0530, Krishna Chaitanya Chundru wrote:
>> On 12/16/2026 5:17 PM, Xincheng Wang wrote:
>>> @@ -1475,6 +1476,8 @@ static int mhi_pci_probe(struct pci_dev *pdev, const struct pci_device_id *id)
>>>  	mhi_unprepare_after_power_down(mhi_cntrl);
>>>  err_unregister:
>>>  	mhi_unregister_controller(mhi_cntrl);
>>> +err_free_state:
>>> +	kfree(mhi_pdev->pci_state);
>> I would suggest to create a API in PCI core, instead of directly freeing here,
>> so that if there is any change pci_store_saved_state, we can just equivalent
>> in the new API, without touching all the client drivers.
> Hi Krishna,
>
> Thanks for the suggestion. I agree that since struct pci_saved_state is
> opaque, it makes sense for the PCI core to provide a helper to free it.
>
> On probe failure and removal, MHI only needs to discard its copy.
> pci_load_and_free_saved_state() would also copy the snapshot taken at
> probe back into struct pci_dev and set pdev->state_saved again.
>
> I used kfree() here to keep the fix easy to backport. vfio-pci does the
> same on its error path in vfio_pci_core_enable().
>
> Would you and Mani be OK with taking this fix as is and adding
> pci_free_saved_state() in a follow-up that converts MHI and vfio-pci? If
> you'd prefer to have the helper first, I can send a two-patch v2.
I am fine either way, I will let Mani to decide on this.

- Krishna Chaitanya.
>
> Thanks,
> Xincheng
>

