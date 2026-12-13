Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797172919;
	b=4D5dibwVAB1ILUch5DcqwNjzieB3Lc/LjjqgFpG81bTGj6fGC3vS+/BsrkhhCDjzwWdM
	 1BKrJ1DxkQcXi7bIKa+ZSGZamLVveA7E/zEX9FHz93t7tihL8U+ZriLctDxxYykZqeI3D
	 WPSEyLp5PI8XdFkMyZqfy1OThDSSorT6kd2GfezpKj2QSlmy6nqK2XfVHasvuUsUcwftZ
	 Ywsac9XON1kOY7I+0nMk1ZBIR5WIJBg2Utc0xdNg6joYw4tRCNY6k/zODqb3fhRhQ/GqV
	 DxvunVC771lxxfYTeCg1jfNnkcqXtRa7ia+/hs798IMOP86BsW3KEAnHCP5floYB66w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797172919;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=GxCA4yKj2JGWoeB4uhwUL7k/+1YjoS69SaVkMxwi7K0=;
	b=BQ4K7TiKJ5jsjj93TARZghpnkCcC2yuYjtaoAjh6t6Ib+7pxYMxutb+plEjbD+WZ6tFz
	 qS2LP6nQ1q6J2yQ2CiH7B7cQT7XbEuCcewbp8/pv8ElpfRi0HJ/RBYMdMmbgPOo1zlovp
	 R3SGOg2EmVPI8Infx4pdLfZIvZ+rk7LUPj1c5tOhHTzJpFte6WIdfnSevZ0VLwPSZMw2K
	 N1IU/yb1VIP+PjBUk1zuXa2aItzQBSIZMEJTtdneR0u/0spIzbOCiEQ+cff/vIUijuIqX
	 uIBMYk0TF7GTFhqvqD7hC0r6LqLmwO+oOxo1+7aaC7s+nECE/g63mjnhJqU/LdkBabw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kZNiIoHA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TDiosxbc;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B67F606A329
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 14:41:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B67F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kZNiIoHA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TDiosxbc
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BDEE1MC4141088
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 14:41:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GxCA4yKj2JGWoeB4uhwUL7k/+1YjoS69SaVkMxwi7K0=; b=kZNiIoHAB9dA8Q+s
	TTYZDjgbtj6kMPSEhg/5FtYUJOh2TPQ+DjJwbDRPREZ0hdjALuGAHQl7AtNYNjuv
	rqnwNTnjFEs9CoZlTbPiwOPEcgjkdtZ6H9EbHDrfP9UMIlcRt5BTA9/eqmF6lgZh
	diDmzJTHHmWnl+dIMFHz1iaeYUbgvUr1GVM0Uene/+3SeEQf5N4O4aW5cVRc4a1n
	GZ8vjioOOGZsmDy88zxruK8B/h/cpDAKwkiWFlmdPuXQTy8WIH129AH+EDNdrczm
	k9XEJ3UVFmAGaHJTkdPRUJ2WxzkNdRbK4LdIa3YWcGPH10Rc1uQ/X1sUNICdVf7S
	2B7lnQ==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyj32txm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 14:41:57 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-341eff9e381so6008034eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 06:41:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797172917; x=1797777717; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GxCA4yKj2JGWoeB4uhwUL7k/+1YjoS69SaVkMxwi7K0=;
        b=TDiosxbc/L7zCy/VhYcK8LFjXpe0zFVuPh/Torz1RNwNkm2Ce5d92ql0oUA5ig4LtH
         ScysbTOLxXgpN7ST/DmrnOZ91txgxYuRqDbS5fTXjo7roLE57Iu8eUUL7vBE97N2oQ0o
         MXuQg76+Be9L/v7j5UtV8N8PcS5ok4DCFGW1xFUwDzecq58u+VIcbYWpSyjt4ufKaKU/
         AQ/WNKJGT0QwwMA3DV+ei9EUsfeLq4kie8q8LJE5ZX7kJIwe+4IUjiC7TCXf4FGpPjWt
         UmSoc4fQcjosrVo5lx0TXi5Eon+j7THU3XtxlizXJASGkEIN5AvSvSkQdEaGaWmBqkJu
         9PXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797172917; x=1797777717;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GxCA4yKj2JGWoeB4uhwUL7k/+1YjoS69SaVkMxwi7K0=;
        b=WnoRNEzxBAiAIHKxi8Ru4GS3yjBMQdRdmX7hgpwZ0bCF/Sj02U3OZ530b405mC5qP1
         iJoRh4gv2Uvcl9T/D4vor2V2Oicvg8GFh2waYWiaFbyAUn0pc06JG4eCroN+6OrmrSb4
         PYA4sgAb8i6nYmOt8Wuv/JVKuo78AX8Ehvyn8xbOSvSjcro2EeMoRrp5vHcfa5f9N+7s
         CvN4tSsQZzC3HniKvTtmNjPAL9NWn04Cfqtudg/JywmakqAPEOfSs92Z8ULE2l2UFW8+
         S7NLR7yOjBBFBh14e+h9qeaCE0QE3lsyr6Z6w/jlTA1n4uOXdCiZY1tQbllchiui+fwW
         q2KA==
X-Forwarded-Encrypted: i=1; AL+hErH6HrVXAqy+v74VqZX2Mk9t823mgv+atwRP8WZrPypIwM617s2YUZPW5dBtzkWJEoU8qPNfcTJB9JLCoU8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFO1l9CcwOnHcv6iV7DTIddP/WI/cwVnDNcyHQWK+1q00Qk1Zyb
	fkvP/ak0nO83Xjow2JhQ2+m9SX8y4CoKmuUAnXD+NfPRPKdkWrZUVAl7U3azXsyidk7vawcho68
	aBZEKpUyMHbirX6MN4KbEll1ITXOw3e5cZ3RMqf2WazE5oH2sCAlwAfSIEijmqZmN9rQ=
X-Gm-Gg: AZFdTZfHRZLWfc+JftaH4rV/AvVC1oaEJSKtENvKMuoXxGdrHDgUq8Dk7kzkFZf9pDo
	IGzqLbUHiQsM4qROLBtyAMnAn//yu5ZcJNoOV0Z0n/2SQ94HoyhxkRjdqQpRa3dWMC77wB1Hsd1
	a8k/pQucUEIARaJC9yX7cOsSyzm8jrTHEeebfbyW4ntC7QsP64My1EC6yTIxRw1fDO3iIXAIpBq
	34FufKiQwJjO2qHyp5WnrmWdWb6/bApZyKB37+w1DzW3Dh8WhihLFaOOOMicIhmJGZ/hPHbf5X3
	yFdrcQBcr8GR0QiOwHap/B4fEHS3AKUiBG3gJlwOpkKS7pnv6A9iZs/2ESqexg5BK62kjKCSNxI
	Dzpnws6B5MCi8Iogr4mur2eNKwqUZSJ3Awt0JfrCUHBRM7LM+zZrtLIX2VijZlLx29kLFIWsoKE
	WHpcZ7gV/vSlQCqfmgvZb0W10Xs9k56TEBH4pEIf8C0dw=
X-Received: by 2002:a05:693c:3942:b0:389:c27a:e550 with SMTP id 5a478bee46e88-389fc968377mr4072183eec.25.1797172916706;
        Sun, 13 Dec 2026 06:41:56 -0800 (PST)
X-Received: by 2002:a05:693c:3942:b0:389:c27a:e550 with SMTP id 5a478bee46e88-389fc968377mr4072147eec.25.1797172916096;
        Sun, 13 Dec 2026 06:41:56 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7289021sm18961778eec.2.2026.12.13.06.41.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 06:41:55 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>
Cc: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Kumari Pallavi <kumari.pallavi@oss.qualcomm.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        =?UTF-8?q?Lo=C3=AFc=20Minier?= <loic.minier@oss.qualcomm.com>,
        Andrey Derkach <gabin278@gmail.com>, Gray David <3059305632@qq.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>, stable@vger.kernel.org
Subject: [PATCH v2 2/2] misc: fastrpc: Keep compute-cb devices across channel removal
Date: Sun, 13 Dec 2026 22:41:38 +0800
Message-ID: <20261213144138.99522-3-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213144138.99522-1-shengchao.guo@oss.qualcomm.com>
References: <20261213144138.99522-1-shengchao.guo@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: ZvWThlLxljQwsAwu_HLhS6A5Jl578v8l
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDA1NyBTYWx0ZWRfXx14FwQ53NRpg
 Mwri5Xf8/QIFauwruoFUOONzEX4mHbAEb+lIZdHDxSLvS9pXoGHyKME/i+LFNbZ4DdhdOmz55cC
 AyqkQCWqrIXLt1REA4L6rIVAzMMeCflYjB+WhaY6d+6E5nXJA7Aa9nGBNBSk9cj1lOhBL8ZaDAS
 R499n6+OM0nRy5vYkOV+gHDcTqesAJOr8oVI8nM6Qph3mxOHT85pxKK+RQyMpMzXMVvPLjmb8IV
 +Y7uwjweE5JE+GnbPkNS/GFxAgZkuo6wDExHfmd/RouLrMR0bO0UQr9BrZOsEugHP8tWWoReBp9
 ylyzHhIJp0uj2jxH8kJmNnUE0nGnGjyev8OH/iP3JH2AJu1OPpYHsqBrDEaLfuYBXfeTUSpBNuc
 At3Cf9ztY4gf8dmc71CAsao8gqwyW6tYp5SudBEq+0TjGTT3cYrQV+rx81Gcp7Ws+tPngh76xFO
 PKP3+iWmuTnVV92xkGA==
X-Authority-Analysis: v=2.4 cv=M4HYuCws c=1 sm=1 tr=0 ts=6b1eaeb5 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=Xfhmjqaibvg-2en31TYA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDA1NyBTYWx0ZWRfX3sdxRudFTt/z
 fdKeYLv3DbOCE8yq/3cwtZuRclYZRhEFRbA0+K5JIQEjUtrVXOwE8n6f138sXs4D2QqPokND+7N
 eAO0RXpXoQDDQWdr7lxGj+7rdLFVUpQ=
X-Proofpoint-ORIG-GUID: ZvWThlLxljQwsAwu_HLhS6A5Jl578v8l
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 phishscore=0
 adultscore=0 impostorscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612130057

The memory of an exported dma-buf, of an invoke context and of the init,
map and mmap buffers of a fastrpc_user is allocated against a compute-cb
device. Userspace may release it only after the channel has been removed,
e.g. when a fastrpc daemon closes its dma-bufs in response to the remote
processor crashing, but fastrpc_rpmsg_remove() destroys the compute-cb
devices right away. Once a device is deleted, iommu_deinit_device()
frees its IOMMU domain and clears its dma_iommu flag, so the later
dma_free_coherent() is handed a freed device:

  Unable to handle kernel paging request at virtual address 0000d4d5dddf6748
  ...
  CPU: 7 UID: 0 PID: 735 Comm: cdsprpcd ...
  pc : dma_free_attrs+0xbc/0xfc
  lr : dma_free_attrs+0x50/0xfc
  Call trace:
   dma_free_attrs+0xbc/0xfc (P)
   fastrpc_release+0x28/0x40 [fastrpc]
   dma_buf_release+0x40/0xa0
   dentry_kill+0xec/0x2d4
   finish_dput+0x1c/0x90
   dput+0x3c/0x40
   __fput+0x110/0x2f0
   fput_close_sync+0x40/0x100
   __arm64_sys_close+0x38/0x7c

A reference on the device would not help, as the IOMMU domain goes away
at device_del() regardless, and the buffers can't be freed at channel
removal either, as userspace may still have them mapped.

Keep the compute-cb devices for as long as the module is loaded instead.
Create them without a parent, so that they don't hang off the rpmsg
device, reuse them on a later probe of the channel, and only invalidate
the sessions on removal. Destroy them at module exit, by which time the
exported dma-bufs and open fastrpc files, which pin the module, are all
gone. A device that failed DMA/IOMMU configuration is still destroyed
straight away, as nothing can have used it.

The issue is seen on Nord Ride by crashing a CDSP while cdsprpcd holds
a fastrpc dma-buf.

Loïc Minier found that it also fixes SoC resets on ADSP recovery on the
Glymur CRD with v7.4-rc6. fastrpc_rpmsg_remove() runs before the remote
processor is stopped, so destroying the compute-cb devices tears down
their IOMMU domains while the DSP may still be accessing them.

The change builds on the driver creating the compute-cb devices itself,
so it depends on "misc: fastrpc: iterate CB nodes manually instead of
of_platform_populate" and "misc: fastrpc: move ADSP duplicate session
creation to the driver", both queued for v7.5.

Fixes: f6f9279f2bf0 ("misc: fastrpc: Add Qualcomm fastrpc basic driver model")
Cc: stable@vger.kernel.org
Tested-by: Loïc Minier <loic.minier@oss.qualcomm.com> # Glymur CRD, v7.4-rc6, mainline and next-20261210
Tested-by: Andrey Derkach <gabin278@gmail.com> # Xiaomi Mi 9 SE (SDM712), backport to 7.3.7
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 drivers/misc/fastrpc.c | 77 ++++++++++++++++++++++++++++--------------
 1 file changed, 52 insertions(+), 25 deletions(-)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index 0833dec76799..d7f069d7d42f 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -2455,9 +2455,9 @@ static const struct file_operations fastrpc_fops = {
 	.compat_ioctl = fastrpc_device_ioctl,
 };
 
-static int fastrpc_cb_init(struct platform_device *pdev)
+static int fastrpc_cb_init(struct fastrpc_channel_ctx *cctx,
+			   struct platform_device *pdev)
 {
-	struct fastrpc_channel_ctx *cctx;
 	struct fastrpc_session_ctx *sess;
 	struct device *dev = &pdev->dev;
 	unsigned long flags;
@@ -2465,10 +2465,6 @@ static int fastrpc_cb_init(struct platform_device *pdev)
 	u32 sid = 0;
 	int rc;
 
-	cctx = dev_get_drvdata(dev->parent);
-	if (!cctx)
-		return -EINVAL;
-
 	if (of_property_read_u32(dev->of_node, "reg", &sid))
 		dev_info(dev, "FastRPC Session ID not specified in DT\n");
 
@@ -2498,10 +2494,8 @@ static int fastrpc_cb_init(struct platform_device *pdev)
 	return 0;
 }
 
-static void fastrpc_cb_devices_destroy(struct rpmsg_device *rpdev)
+static void fastrpc_cb_sessions_invalidate(struct fastrpc_channel_ctx *cctx)
 {
-	struct fastrpc_channel_ctx *cctx = dev_get_drvdata(&rpdev->dev);
-	struct device *rdev = &rpdev->dev;
 	unsigned long flags;
 	int i;
 
@@ -2509,12 +2503,21 @@ static void fastrpc_cb_devices_destroy(struct rpmsg_device *rpdev)
 	for (i = 0; i < cctx->sesscount; i++)
 		cctx->session[i].valid = false;
 	spin_unlock_irqrestore(&cctx->lock, flags);
-
-	device_for_each_child_reverse(rdev, NULL, of_platform_device_destroy);
 }
 
+/*
+ * Buffers allocated against a CB device, e.g. an exported dma-buf or the
+ * init memory of a fastrpc_user, can outlive the channel that created the
+ * device: userspace may keep them across a remoteproc restart and only
+ * release them afterwards. Freeing them takes the device's IOMMU domain,
+ * which is torn down once the device is deleted, so a CB device is never
+ * destroyed along with its channel. It is created by the first probe of
+ * the channel, without a parent so that it doesn't hang off the rpmsg
+ * device, reused by every later probe and destroyed at module exit only.
+ */
 static int fastrpc_cb_devices_create(struct rpmsg_device *rpdev)
 {
+	struct fastrpc_channel_ctx *cctx = dev_get_drvdata(&rpdev->dev);
 	struct device *rdev = &rpdev->dev;
 	struct platform_device *pdev;
 	struct device_node *np;
@@ -2524,10 +2527,16 @@ static int fastrpc_cb_devices_create(struct rpmsg_device *rpdev)
 		if (!of_device_is_compatible(np, "qcom,fastrpc-compute-cb"))
 			continue;
 
-		pdev = of_platform_device_create(np, NULL, rdev);
+		pdev = of_find_device_by_node(np);
+		if (pdev) {
+			/* Still registered, so the reference isn't needed */
+			put_device(&pdev->dev);
+			goto init;
+		}
+
+		pdev = of_platform_device_create(np, NULL, NULL);
 		if (!pdev) {
 			of_node_put(np);
-			fastrpc_cb_devices_destroy(rpdev);
 			return -ENODEV;
 		}
 
@@ -2545,22 +2554,20 @@ static int fastrpc_cb_devices_create(struct rpmsg_device *rpdev)
 		    !device_iommu_mapped(&pdev->dev))
 			err = -ENODEV;
 		if (err) {
+			of_platform_device_destroy(&pdev->dev, NULL);
 			if (err == -EPROBE_DEFER) {
 				of_node_put(np);
-				fastrpc_cb_devices_destroy(rpdev);
 				return err;
 			}
 
 			dev_err(rdev, "skipping %pOF: failed to configure DMA/IOMMU: %d\n",
 				np, err);
-			of_platform_device_destroy(&pdev->dev, NULL);
 			continue;
 		}
-
-		err = fastrpc_cb_init(pdev);
+init:
+		err = fastrpc_cb_init(cctx, pdev);
 		if (err) {
 			of_node_put(np);
-			fastrpc_cb_devices_destroy(rpdev);
 			return err;
 		}
 	}
@@ -2568,6 +2575,14 @@ static int fastrpc_cb_devices_create(struct rpmsg_device *rpdev)
 	return 0;
 }
 
+static int fastrpc_cb_device_destroy(struct device *dev, void *data)
+{
+	if (of_device_is_compatible(dev->of_node, "qcom,fastrpc-compute-cb"))
+		of_platform_device_destroy(dev, NULL);
+
+	return 0;
+}
+
 static int fastrpc_device_register(struct device *dev, struct fastrpc_channel_ctx *cctx,
 				   bool is_secured, const char *domain)
 {
@@ -2794,7 +2809,7 @@ static int fastrpc_rpmsg_probe(struct rpmsg_device *rpdev)
 		data->unsigned_support = false;
 		err = fastrpc_device_register(rdev, data, secure_dsp, domain);
 		if (err)
-			goto err_depopulate;
+			goto err_notify;
 		break;
 	case CDSP_DOMAIN_ID:
 	case GDSP_DOMAIN_ID:
@@ -2802,7 +2817,7 @@ static int fastrpc_rpmsg_probe(struct rpmsg_device *rpdev)
 		/* Create both device nodes so that we can allow both Signed and Unsigned PD */
 		err = fastrpc_device_register(rdev, data, true, domain);
 		if (err)
-			goto err_depopulate;
+			goto err_notify;
 
 		err = fastrpc_device_register(rdev, data, false, domain);
 		if (err)
@@ -2810,7 +2825,7 @@ static int fastrpc_rpmsg_probe(struct rpmsg_device *rpdev)
 		break;
 	default:
 		err = -EINVAL;
-		goto err_depopulate;
+		goto err_notify;
 	}
 
 	if (data->domain_id == ADSP_DOMAIN_ID && data->sesscount > 0) {
@@ -2837,7 +2852,7 @@ static int fastrpc_rpmsg_probe(struct rpmsg_device *rpdev)
 	if (data->secure_fdevice)
 		misc_deregister(&data->secure_fdevice->miscdev);
 
-err_depopulate:
+err_notify:
 	/*
 	 * A registered device node may already have been opened, so a user
 	 * can hold a cctx reference. Drop only our reference instead of
@@ -2849,7 +2864,7 @@ static int fastrpc_rpmsg_probe(struct rpmsg_device *rpdev)
 		fastrpc_notify_users(user);
 	spin_unlock_irqrestore(&data->lock, flags);
 
-	of_platform_depopulate(rdev);
+	fastrpc_cb_sessions_invalidate(data);
 	fastrpc_channel_ctx_put(data);
 	return err;
 
@@ -2897,7 +2912,7 @@ static void fastrpc_rpmsg_remove(struct rpmsg_device *rpdev)
 				&cctx->remote_heap_addr, cctx->remote_heap_size, err);
 	}
 
-	fastrpc_cb_devices_destroy(rpdev);
+	fastrpc_cb_sessions_invalidate(cctx);
 
 	fastrpc_channel_ctx_put(cctx);
 }
@@ -2984,7 +2999,19 @@ static struct rpmsg_driver fastrpc_driver = {
 	},
 };
 
-module_rpmsg_driver(fastrpc_driver);
+static int __init fastrpc_init(void)
+{
+	return register_rpmsg_driver(&fastrpc_driver);
+}
+module_init(fastrpc_init);
+
+static void __exit fastrpc_exit(void)
+{
+	unregister_rpmsg_driver(&fastrpc_driver);
+	/* Exported dma-bufs and open fastrpc files pin the module, none is left */
+	device_for_each_child_reverse(&platform_bus, NULL, fastrpc_cb_device_destroy);
+}
+module_exit(fastrpc_exit);
 
 MODULE_DESCRIPTION("Qualcomm FastRPC");
 MODULE_LICENSE("GPL v2");
-- 
2.43.0

