Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797483131;
	b=lbDVw+UVihH4XdzFV3VTNHgIhvs/J6aoI7o7updvioTgHSOimBgaZ+d4OffJLZhilGY+
	 0t5Fec0uUns3NU/xNQqfcFflhsjTp8iJAuSgkK9OQV//HMU2PgsLT734J8H7bOkAtyR2r
	 nVzxivlMS6dxJOWjVw/IFG9UxNBL5JI9g1PepOG5davbFwTro7fpa6AdGkUO28uanqyIM
	 MtYJXH/mThoXUvq6X2jtk+xbY1ttvvvC7ehfAp2HpvtLHz6apCBQZMT4XhinrHRRCwt6I
	 98ypCh+CZOQMkUVVo6wBRldasIoUeHxcDZEKCNZD1zlP+lKj/fjaFnuBHiWN2qCnhvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797483131;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=eMsjNzoGOTMBaXwR6Qs6ZcPcmNH2bCdxa6HWouNNW24=;
	b=u7v6Z+Hs4n6aQ2bmp4MT6XN8LX9900XguaXKukPURPSQ6dhEJiF1P/gZbkqHz9b6LAJt
	 FwA+TVZFXOPPM0syCDjgW6+6NTTHHRwEilpKmnYF5OoBURXgNTo0UOm0HUEdTb40qi6wj
	 45LJbClVYO7omGOtlb6Q8h5xG7NGSKGseMcKVraCELSUUtLL33arWlAKUw8yrORh+0gUq
	 oDWWULLNkOKUkdg1/t+Zq9xMqG5qV+woLeZqj/vUvlhscqc4/XHdjGLDRyzafTDmYWpjX
	 w/GkRRb28w+zEHeXDLyQykrVH9Yfld6K0oK9Fry8KW/1rNvq7TnEnhSHm2ZlZfBGX4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B25DB606A321;
	Thu, 17 Dec 2026 04:52:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B25DB606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=eMsjNzoGOTMBaXwR6Qs6ZcPcmNH2bCdxa6
	HWouNNW24=; b=XBxJa6ZnmWM716btLZWWAjP+OvshOqPRqNP+15Og5SrCOT/HHo
	j8YURoQxHKWZLKbTXmBjpcBFSIwtNkoDFB8ddwTt8t/TSyB1a9raExEafxdWhsBS
	Y4c61rjLelNhVjQIEheVj7Wj5UXTdOD8ikld65+zATjSPi285C5qje9PI=
Received: from stu.xidian.edu.cn (unknown [113.200.174.75])
	by hzbj-edu-front-2.icoremail.net (Coremail) with UTF8SMTPA id BLQMCkAW3pRuaiNrz5tgAA--.9346S2;
	Thu, 17 Dec 2026 12:51:58 +0800 (CST)
From: Xincheng Wang <26031212453@stu.xidian.edu.cn>
To: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
	Manivannan Sadhasivam <mani@kernel.org>
Cc: Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
	mhi@lists.linux.dev,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>
Subject: Re: [PATCH] bus: mhi: host: pci_generic: free saved PCI state on error and removal
Date: Thu, 17 Dec 2026 12:51:57 +0800
Message-Id: <20261217045157.134246-1-26031212453@stu.xidian.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <816485a7-5705-4a8f-9817-c91e2e8daf11@oss.qualcomm.com>
References: <20261216114735.115062-1-26031212453@stu.xidian.edu.cn> <816485a7-5705-4a8f-9817-c91e2e8daf11@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:BLQMCkAW3pRuaiNrz5tgAA--.9346S2
X-Coremail-Antispam: 1UD129KBjvJXoW7tF1UGFW5AFWxAw4UJF15twb_yoW8Jw4Dpa
	98Crn8KFWkCa9agFnrJr43Arn5Ja13W345ury8Gw17t3ZIkryFgFyvya43KryxurWvkay2
	vr4jvryDZ3yY9aUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9Sb7Iv0xC_Cr1lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVWxJVW8Jr1l84ACjcxK6I
	8E87Iv6xkF7I0E14v26r4UJVWxJr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8I
	j28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jrv_JF
	1lYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxG
	rwCY1x0262kKe7AKxVWUAVWUtwCY02Avz4vE14v_Gryl42xK82IYc2Ij64vIr41l4I8I3I
	0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWU
	GVWUWwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI
	0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8VAvwI8IcIk0
	rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r1j6r
	4UYxBIdaVFxhVjvjDU0xZFpf9x07jFT5dUUUUU=
X-CM-SenderInfo: yswqjiqsrskkut6v33wo0lvxldqovvfxof0/1tbiAgUKBWsipmBg5gAAsB

On Wed, Dec 16, 2026 at 06:13:45PM +0530, Krishna Chaitanya Chundru wrote:
> On 12/16/2026 5:17 PM, Xincheng Wang wrote:
> > @@ -1475,6 +1476,8 @@ static int mhi_pci_probe(struct pci_dev *pdev, const struct pci_device_id *id)
> >  	mhi_unprepare_after_power_down(mhi_cntrl);
> >  err_unregister:
> >  	mhi_unregister_controller(mhi_cntrl);
> > +err_free_state:
> > +	kfree(mhi_pdev->pci_state);
> I would suggest to create a API in PCI core, instead of directly freeing here,
> so that if there is any change pci_store_saved_state, we can just equivalent
> in the new API, without touching all the client drivers.

Hi Krishna,

Thanks for the suggestion. I agree that since struct pci_saved_state is
opaque, it makes sense for the PCI core to provide a helper to free it.

On probe failure and removal, MHI only needs to discard its copy.
pci_load_and_free_saved_state() would also copy the snapshot taken at
probe back into struct pci_dev and set pdev->state_saved again.

I used kfree() here to keep the fix easy to backport. vfio-pci does the
same on its error path in vfio_pci_core_enable().

Would you and Mani be OK with taking this fix as is and adding
pci_free_saved_state() in a follow-up that converts MHI and vfio-pci? If
you'd prefer to have the helper first, I can send a two-patch v2.

Thanks,
Xincheng

