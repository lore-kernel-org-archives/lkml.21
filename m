Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.132.180.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914514;
	b=swbegGr9uvCSogdIgAUKsl8iDN/3/JUMq/JdUKCPFq4gFtvzPXFo7rgRHEkjHpg7XiwP
	 zD6HK/6dKy9iqa7qWeId5h++7++Awn7LMjbZ3BNhu4Ajc6VYeH9bVHOvgBZ52EjyNjHvD
	 PiABJ8mXM9oOx9dk/Prt5CtrKMS1v4LhH1j5YHIrEAK5GQiwegB/XW/ZGyA2/lyEdQxut
	 J3PNUqATcLhSny3LXM937lSFy8p5lV6gtTDh4dd5YaBlM1Dcuzh5A2p7QWioEe2Qa22Vf
	 SnTqLmBrwWlob6d1fOUmaaG3nye8eyYdsSttZZ2NAlIXnVB3EyN/3Es29fDfmJr287w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914514;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:To:CC:
	 In-Reply-To:References:Subject:Message-ID:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:X-Originating-IP:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info;
	bh=i7Kd8EqlyvSc9CO4M3Xrivei9UnNN+cYDbpR8XQhNSQ=;
	b=3qA3EzUv8DsUWHRvJOkIuZTrWhXxql4AsDkjWO+WFtGoOg+PYFuXdpeHDj3bgPFHj9Ij
	 5INBvIiMmcGergkpIV/FiOP0K13HaN2dxHMlm1+Onot3U7e2pgKMFe8LSdfBrtrDlQ3bu
	 YrkTEaj5IpMfZKhZbBMVmX5izAKTIXlY8mUCVWtlIqx7OJPPZ+kx1ZU5iRZJXAde3h63P
	 RJDXOwRiQ2IFStSj3F/MEE6SOs1pBZvncXaFjTZR/A6Vk4iL6NYHUt6YwgjW7j+KTKHtS
	 B11pgD4mU8IFSJsoVWaJwV/ycHreM5IE3F0tudVAA5qoMbHhy5DV2D3znlDzNfVLxcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=imgtec.com;
	spf=pass smtp.mailfrom=imgtec.com;
	dkim=pass header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=V62IJg5U;
	arc=none smtp.remote-ip=185.132.180.163
Received: from mx07-00376f01.pphosted.com (mx07-00376f01.pphosted.com [185.132.180.163])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51D89606A329
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:55:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51D89606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=imgtec.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=imgtec.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=V62IJg5U
Received: from pps.filterd (m0168889.ppops.net [127.0.0.1])
	by mx07-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id 6BA5Ogg13555233;
	Thu, 10 Dec 2026 14:54:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=dk201812; bh=i
	7Kd8EqlyvSc9CO4M3Xrivei9UnNN+cYDbpR8XQhNSQ=; b=V62IJg5U/qXvnqVcO
	utoBF3MwbfRqwpBrKXIFQhqRDJmDzGkEUF9w7HnfN8N/VVyzVgKiEQHMyHiouAut
	wsIFNjsUkSrQulMjd7xk8eW9tyg3sf/vKjKAsBuVkMqqv8KuAfP5+zjjG1NG5S0C
	90scy3aR6HNM3FKzHiRZhyspDVXs8TmVp0oCan4AWAI/PpDKpsH8O3bxiOlgibNo
	J+MJ0CKztiTYAYEYE2lp+dgi8drruxlbcLGRf0WqK5OlspxVIGzUDUmAmiXlaQPA
	dPyFSj6scyRtmDeGQwhXznga5OqD2rbV6dR4wpTB+sTZEmhTrqn/t2PI5lggPIWO
	kTZiw==
Received: from hhmail02.hh.imgtec.org (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
	by mx07-00376f01.pphosted.com (PPS) with ESMTPS id 4je0ffjkk8-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT key_exchange=secp384r1);
	Thu, 10 Dec 2026 14:54:52 +0000 (GMT)
Received: from NP-A-BELLE.kl.imgtec.org (172.25.2.98) by
 HHMAIL02.hh.imgtec.org (10.100.10.20) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 14:54:51 +0000
From: Alessio Belle <alessio.belle@imgtec.com>
To: Luigi Santivetti <luigi.santivetti@imgtec.com>,
        David Airlie
	<airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst
	<maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        Karl Mehltretter
	<kmehltretter@gmail.com>
CC: Faith Ekstrand <faith.ekstrand@collabora.com>,
        Sarah Walker
	<sarah.walker@imgtec.com>,
        Frank Binns <frank.binns@imgtec.com>,
        <imagination@lists.freedesktop.org>, <dri-devel@lists.freedesktop.org>,
        <linux-kernel@vger.kernel.org>
In-Reply-To: <20260912063021.43076-1-kmehltretter@gmail.com>
References: <20260912063021.43076-1-kmehltretter@gmail.com>
Subject: Re: [PATCH] drm/imagination: Fix PowerVR UAPI constant references
 in kernel-doc
Message-ID: <179691449107.185841.10006366187849284090.b4-ty@b4>
Date: Thu, 10 Dec 2026 14:54:51 +0000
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
X-Mailer: b4 0.16.0
X-Proofpoint-GUID: 1rNM2tdzpB1li0cmt3glZkrlldd6J15Y
X-Proofpoint-ORIG-GUID: 1rNM2tdzpB1li0cmt3glZkrlldd6J15Y
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1OSBTYWx0ZWRfX+LVW2X8hOtzn
 oHUvyRYDQBmUQzkSwundVPaF68BSfMZYkxDlo6cpOZdaDRABBxZF3o0vbqefusSqmTPQWslE9vp
 kZKr0aaGKgdlelCJt5oiTkYrQid6z6v8PM2O28rwMOAiEI+cHBnNnomclLsYofkFQ5VLiOJbK76
 9HEg020uXErkdOky5eV7LffyNGYMyUq5bZKiYOva8/YYEhflgyRYySq4LMceg/NV6Ud0k/JEh/z
 PRaRFYhhKnveuk+/gLEyJCI87PauVFdR7cnEA3rjBBzCQkpf4XY16QeR0HtNYxBHTSaDLg+ORes
 Xy23rD8nFnDMt5J3+aJY0w0o8KgMtnFt8FK8jp1SsDcTyT6IVpi0gfZjUAj5gtBFSLmAg3WU3hs
 fxgAV6uYSxdwiZvtXLA15jHrEEJwhBEQPtnw/2J0CJyj8VV3YotvOiYqM7hnsBDSAUNAFXZmhcH
 4lQnyqpORc5Rwrlnxlw==
X-Authority-Analysis: v=2.4 cv=G6uJgNk5 c=1 sm=1 tr=0 ts=6b1abd3c cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=YuoiNoESggIA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=7RYWX5rxfSByPNLylY2M:22
 a=r_1tXGB3AAAA:8 a=3vK7UadtuwA7WpSuRLUA:9 a=QEXdDO2ut3YA:10
 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1OSBTYWx0ZWRfX0bPyGbXya3U1
 sHLdmdeM/uSYghM2RkUvLBPlHuMvu5tIjnIooNEuqkrR5fYWf9t3tcj+iXxSYZl4asRfM3jlvlm
 ux4GqCKq7OymemrDZCUlBd9HWfdMt90=

On Sat, 12 Sep 2026 08:30:21 +0200, Karl Mehltretter wrote:
> The PowerVR UAPI comments contain misspellings of the enhancement query
> selector, two buffer object flags, and the job submission ioctl. The
> correct names were already present in the UAPI definitions when these
> comments were introduced.
> 
> Use DRM_PVR_DEV_QUERY_ENHANCEMENTS_GET, DRM_PVR_BO_PM_FW_PROTECT,
> DRM_PVR_BO_ALLOW_CPU_USERSPACE_ACCESS, and DRM_IOCTL_PVR_SUBMIT_JOBS in
> the corresponding comments.
> 
> [...]

Applied to drm-misc-next, thanks!

[1/1] drm/imagination: Fix PowerVR UAPI constant references in kernel-doc
      commit: b95aec41b479cc5e22b450e4fd516e6cb64ee9aa

The propagation of these fixes to the rest of the driver will be done
separately.

Best regards,
-- 
Alessio Belle <alessio.belle@imgtec.com>

