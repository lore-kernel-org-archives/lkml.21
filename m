Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.136.64.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796059882;
	b=Qk5RTp4bkcGeb8P4l7+htdHSd+ERaOIOFjlW88HcAlkQcG5hR4/jp5E9bYa7u6vkAyxg
	 Sph8pfn0q3Ta83hxlYQOPbCjP7ONUDs4p0Fkwatd5uvZPEEP+MwpUvL+G5xUVruncPUq3
	 /zWRr+dxJOeF6/FcrEc7XgmT6zqCjldfFMwItzpw0oISCXp5pQUqRHzmi49/0Amk4oR4C
	 AK/BWUes15SIzE+dhOx1yUtiM4NKbo4QYE97ozGmsoL/Dyvx55aQkk9eQ1AXsld1PWWbh
	 vCZApt+QIBPNPoMkJDD8CkSnXbuAbtbidYXefFnWRAxJ22TTg4QDwsYhDfp+bIRvQWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796059882;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-Id:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Flowmailer-Platform:Feedback-ID;
	bh=M+BnakbgY5rzoPTWu5hDQT7QyV/s7WnaU7P8D/PlAyc=;
	b=bjYubu+n6sEbng3rJ+MqgxsFwJFk1eP9/N8/ycxqywmpUI+r/LULP0OWsC1yORxVxXfm
	 ab7O0dm1yg6wr/c4N6+aXN7DCBjUKfSAK8O8hDzbW8Nidf+UAumwVjn8nfhHyx7VTsXT7
	 VIJc3tEoWAkgDUaixIIWKOrV8Z4PrccsLKlOI8q0SiU9BtCBsP9dTOQm/8DdCAbE+JdMc
	 5X6T7drviBFDcFxdyJFKENJf/LV2l+qyYSd2TtWMuhwq1NUYbL4YMul1CqyLYPRaJXJn8
	 QUCYlLgFBuSfMNKmz7lq4TXxz/TvT/kRt8kQfhRYq1BzWym/n8El7Fj0n7gttZghRyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=rts-flowmailer.siemens.com;
	dkim=pass header.d=siemens.com header.i=michael.haener@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=fZ66gBGY;
	arc=none smtp.remote-ip=185.136.64.226
Received: from mta-64-226.siemens.flowmailer.net (mta-64-226.siemens.flowmailer.net [185.136.64.226])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A52E606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 17:31:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A52E606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rts-flowmailer.siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=michael.haener@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=fZ66gBGY
Received: by mta-64-226.siemens.flowmailer.net with ESMTPSA id 2026113017311887da7e83510002070b
        for <linux-kernel@vger.kernel.org>;
        Mon, 30 Nov 2026 18:31:18 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=michael.haener@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=M+BnakbgY5rzoPTWu5hDQT7QyV/s7WnaU7P8D/PlAyc=;
 b=fZ66gBGYYKW4+VK/NOjUbNRC3bB1yAjddw8GjRWx3FjeLw0VaoY3Ureou4F3I0rDCe2nA7
 42Z/btMhd3EU9Hv9opYuQmXrx7/A7fB9QdVGajgmE5GjxFUyUM1IIP4F6eW4xzfxlFoSnBX4
 QgjrWiHm79YivERsva3OGy5M13GIyFsz9wbj7boxiDSItwzwZ60a8LHqCVcfqjwS6NPVTXVl
 yJtcgh7+sY2HBwGSrJgk7Z/8MyYALekpsy6BPvySc4jeD/oRG7j/it7u94PWLkJ5aWKkApmI
 kRO7B0SJmBiulhTZQD4pZxVY6UhXeKiA1B3ddUONGkgfrNFmgYaQOcSA==;
From: Michael Haener <michael.haener@siemens.com>
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: Michael Haener <michael.haener@siemens.com>,
	Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Avri Altman <avri.altman@sandisk.com>,
	Luke Wang <ziniu.wang_1@nxp.com>
Subject: Re: [PATCH 0/2] mmc: speed up secure erase on ISSI IS22TF128G eMMC
Date: Mon, 30 Nov 2026 18:30:39 +0100
Message-Id: <20261130173039.129024-1-michael.haener@siemens.com>
In-Reply-To: <CAPx+jO_KCQutNC7wj5a4ZKtqmA6BKTYhzD3_s1p7a8Q=aVKPWg@mail.gmail.com>
References: <20261111120759.100830-1-michael.haener@siemens.com> <CAPx+jO_KCQutNC7wj5a4ZKtqmA6BKTYhzD3_s1p7a8Q=aVKPWg@mail.gmail.com>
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
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-664519:519-21489:flowmailer

On Mon, Nov 30, 2026 at 5:15 PM Ulf Hansson <ulf.hansson@oss.qualcomm.com> wrote:
> Even if we don't have a card at this point that needs patch2, I think
> it's better to tag them both for stable.
>
> Otherwise we would need to keep track of this, when there is another
> quirk added for another card in the future.

Makes sense, thanks for adding the tag.

> The above said, both patches applied for fixes and by adding a stable
> for patch2, thanks!

Thanks for applying!

Kind regards
Michael
