Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499719;
	b=XnK5rk0jmK12lUNcMv4qVNWl1kcrV5ABWPQII3vgMvTVGMW4rRFbdh43i6wvOKYHnukS
	 J2Cf42A/DGdBYCNGWwPHTEskCSnlC49AxeWXqBmdaycTmR8tbkV0Sz44ci9XqlHG5BL4R
	 C5Math+0NSnAd0tYJij8Ko8Uel9QTknYhukJ2v6zqSJpUDUiKMQ1ZpGjOBO3ytmPoKce7
	 a6dvuOjPGT3o4UqhiSD+Z82eaVtPISngmlizi5oF1OJvClpNmkKZgyKi7D1FTPF6aUKvK
	 fzrMGvQ9hNnUtPkfHAWLDEfFSwLZgFsCRw4V6gd9AGCLLDKGqsvwyP0zkzSYzUyN0lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499719;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rfBwxm3x944lxmWWSR9HTRKxGLJWR/4fJ3vbo1fJZCg=;
	b=CNdzwSvu2Wp+qehboovwG87/FyDd+zBh8c4VknOHJAILWt+hAOPAKpZRrJ1JPGKGROyU
	 GVUYzjLwlerQMkbcmT+z/vLmezRjmbD4TJHyMZ/6PVGrPEbvG2lBxZo2L5yYVY1+E1tC/
	 ZDx0RCKonKe2jE3uh14BTHYRA4iODofqG1OY8yXZXJhwRk13hJ+PbgL8dFIG1ljvuJbU5
	 WvkePUC3LfQC2oHYO6/UqdUG5+ltJfd8xCqfNujyuzPC7KDu0hhw67Pfp2xqM27NzZ86S
	 tVXso+RqMqFHNyQYEjvfODKLET0ggktrIp4+rVe7ipLtaFVgAXQTp1K/7tI3Pw44Tvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NrBuIb22;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="cO5XP/B/";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 406EB606A339
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:28:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 406EB606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NrBuIb22;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cO5XP/B/
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7cDIh4071470
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:28:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rfBwxm3x944lxmWWSR9HTRKxGLJWR/4fJ3vbo1fJZCg=; b=NrBuIb22Zv14dk41
	WxGw336Wmt+l/cENy3m6nU4iWNdmXr91zlC1KptCXhy9bHOH9cI3r4trhAqaPBg9
	jazIWKpeGfGkQ9VAedkJzy4vOXYA/AW1kDH53g5LTcFitEo/b7izjmQqviV+kyaX
	Qwxdd6gv4dI/2dJQvU+MoXBoZOzC+HAZ33poAwvsH2eFrINF3UG4Ie+E/aQx9oid
	rR3Gzcd8iY3RVwEP/utYHXlMxpYWSccX9zyvS5urMTjlQA3ewy/ujiquWlcj1GXT
	uzD+4q5O1rQDBL5zcktP79DFWaF2kPKLkbnSXcq0zdkl0PABzxvukC+gGSrLuBJL
	jvZz0A==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9h4a8w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:28:38 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f20fbb4420so7074265ad.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 01:28:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797499718; x=1798104518; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rfBwxm3x944lxmWWSR9HTRKxGLJWR/4fJ3vbo1fJZCg=;
        b=cO5XP/B/pKKQFqCPlXsRJBwofImlfeNsvTHoj17rCav9SFWrdDUABHJXJZfk1Oq0J2
         /+fylY31FsSwyOzaDyGmMhZMRuNBMd3INR8iTwc3LsHhGXA8eks3bRIb+Zcgx0wMtiT/
         ZntKCieSoJVxqN2Dy94uK5l1p9AX1VK9ZWZKfSCJxOmi7HRkqh6c445h5v1zyqanymgZ
         dUPoEb2ta7VBzabwlDV1bOiFdkpAFuDssp2UI/eT6pdJwWLs8ZgNCeTF7OfQMiYvipl4
         IbmZ7pebu9hqimhXKlCbAMmn7dny5Ul7LuLEJUHfgClcZW4jre4X8Y+igrd7ZVoiPM19
         xG5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499718; x=1798104518;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rfBwxm3x944lxmWWSR9HTRKxGLJWR/4fJ3vbo1fJZCg=;
        b=ua0dXsK3lgAwU+6HlUnS3G/7sQ+UfVLqIRQL+WbMjKjxPsVL7qwKCJ669wU5hYTb6V
         KELKdngGHXuIY9e+rMHTjdqWAXgNuwvS8eM13Qcpt+4oBnKs9ngWHKpF8Irk4LWqaRiB
         EOziuNixAjGkZQM3YYZYDt2dVKPf0JC2Nm45xhEK6NAPD8JHtK4fp/Ai0KVk83lGmUYM
         TZx+P9o0GL0xKrCyztqjjybYD7iJ9vz9kxjTFT0D2PDBI4w/0pya6O+zGPmf/U4ze/eh
         L/MHhqi47l+d4ATOaMyo9vw3FI+fMCmRQFVenICvMkS4D2P2Gw99mvkEuy0fWRgPEPao
         Znjg==
X-Forwarded-Encrypted: i=1; AL+hErFNU4ExtDYyzN1gGkuZYg9Mhr6Ce39zHsksvtM019qHOQLjDmnTIs49Ks+Z914FCi1qB6MhBRc3fAcxFJM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGOpgXQrVv9MyDMRcQ7q5t3+LQUo1TqxhF+ax0IpI1X05JQIBCs
	HoOY6WKUdZaZNnjLglVlbz2cOi5SQ/PkO0QSGxIxJF+4Cqkc1U1kPxO1B3nAl/g9T88O0FFRTqW
	6hGS+/xK5xb7Ihdf4b4N4qwVHa3l4+Wbd+ibixO03ngh9E5AiEa6A8CJBXhT5tkq+n0g=
X-Gm-Gg: AZFdTZfU2wkACRlmV6uq5M/YRyQ6Sjbo2l8JQAGh8XW10UVxmd7XFECRkiMY709pNw0
	GJlIZAytjISlzhOB2hNK0IFLNM8piv95EaM3gT3Y3f+dQqNixz6GCsiOy2Z969cN2EDhh1P5rvN
	+Dx/QemfQN1OLScaNi7iRHBWDQG0eQ36eev4zAff/d588+YiMxZXWR6HLT6CmL90Q5GspyRTRkG
	X6+pviH/FFZIuNcJm/6tFAE59H9phtK6xsWl7neJALfheIUteZroeUZFgS/ampomjvLFPnG+AKP
	+yo4gJEg9vDv22YKFGp6Qs6Y5lZHvj4KUaiHovzVvM/CHD3zt0t+47Ucohie7qhTarOfTp6ard8
	uTv+/zLaIE87P/gvIguPgL4R445tMzufyEiqaq8Ef/FJzDkNEoaxUaXXLhfLEaJfN840XHPZk9v
	rL8JQyo1eGjiQ=
X-Received: by 2002:a17:902:d2cb:b0:2f5:3b47:af04 with SMTP id d9443c01a7336-2f548691da0mr9225825ad.0.1797499717807;
        Thu, 17 Dec 2026 01:28:37 -0800 (PST)
X-Received: by 2002:a17:902:d2cb:b0:2f5:3b47:af04 with SMTP id d9443c01a7336-2f548691da0mr9225595ad.0.1797499717286;
        Thu, 17 Dec 2026 01:28:37 -0800 (PST)
Received: from [10.219.56.59] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cc439bsm71619465ad.57.2026.12.17.01.28.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:28:36 -0800 (PST)
Message-ID: <d4305c06-cfbe-4d07-8bd4-729068e28272@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 14:58:33 +0530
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
Subject: Re: [PATCH] misc: fastrpc: Set .owner = THIS_MODULE in fastrpc_fops
To: Ian Rogers <irogers@google.com>, Srinivas Kandagatla <srini@kernel.org>,
        Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-kernel@vger.kernel.org
References: <20261206172023.3905134-1-irogers@google.com>
Content-Language: en-US
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
In-Reply-To: <20261206172023.3905134-1-irogers@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzNyBTYWx0ZWRfX/2+igj+j37ez
 g/VT8qxyRxiNq656bagpnfOfv+Sl7OjysZ6vaydPRqlxNQT3aP2g8HhSEqHaBHvY5XD3RbkVaax
 jj/pe53vGGoe26aQwwcBirggc6jFl6agM9bRqFPWoF9aF9ZIZMjJ07GyONkh2Dt3J6IYzDlESE6
 85lxNKBVE5XaWFAonoWJoBFHXOGTHZmycQjnFb5QWKue+cpaRkGbTd1lbUrh/sveCTG8RtZydPx
 bdDbmTzpQ6WiEc1KsA4xOaTiBJCyXQ/aNqI/911Ke7l8knn54HNkyMUzfjTsNrSTEPEVhb9iMiU
 BLxzDXDQPoCsDdWzsL+eERzoTPDBGQsE3xkTMGflUW7m60bQDKDNXjB1Grp+ZzCuPQWW73GASBU
 gqqSsbA857izbPu6xSPwrEgR0bufRKlSi7W1EKzMm8vPEDyN5/Qicl205H26r5jDPDXVfXGKSfp
 alhPecfMImK8s/0kCWA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzNyBTYWx0ZWRfX4LKf9/YYpgvR
 KPKg9j3JzdUF7KS5T8t+CEkIZgoiULREyeoLVDKY59fASIXQC5Ow4QH5TWCZp7iVbk7EK2HU1Jj
 hOhTcN3gQ/J9Lhz8rp/YqoLIuECk7fk=
X-Authority-Analysis: v=2.4 cv=Xv5vqlF9 c=1 sm=1 tr=0 ts=6b23ab46 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=1XWaLZrsAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=akwxxA4v-xpWGCnE0pEA:9
 a=QEXdDO2ut3YA:10 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-ORIG-GUID: oBNtwx5QcsA1mSVDeeQkesr71T36Hwfy
X-Proofpoint-GUID: oBNtwx5QcsA1mSVDeeQkesr71T36Hwfy
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 clxscore=1015 impostorscore=0 malwarescore=0
 adultscore=0 suspectscore=0 bulkscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170037

On 06-12-2026 22:50, Ian Rogers wrote:
> fastrpc_device_register() registers /dev/fastrpc-* character devices via
> misc_register() using fastrpc_fops. When userspace opens a miscdevice,
> misc_open() calls fops_get(iter->fops), which runs
> try_module_get(fops->owner) to prevent the owning module from being
> unloaded while file descriptors remain open.
> 
> Because fastrpc_fops omits .owner, try_module_get(NULL) silently
> succeeds without taking a module reference. Although
> fastrpc_device_open() takes a reference on fastrpc_channel_ctx, nothing
> pins fastrpc.ko itself, so rmmod fastrpc can unbind the rpmsg driver and
> unload the module while userspace still holds open file descriptors. Any
> subsequent ioctl() or release() on those descriptors then jumps into
> unmapped module text.
> 
> Set .owner = THIS_MODULE in fastrpc_fops so the core miscdevice open
> path pins the module while any /dev/fastrpc-* fd is open.
> 
> Fixes: f6f9279f2bf0 ("misc: fastrpc: Add Qualcomm fastrpc basic driver model")
> Signed-off-by: Ian Rogers <irogers@google.com>

nit: Cc: stable@vger.kernel.org
Reviewed-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
