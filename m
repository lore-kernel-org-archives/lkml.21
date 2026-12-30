Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.27.115
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798590491;
	b=1OqKy1ouVho1DfohZg4QmpQ+DUNFLMdgiLhrSNqtJXzI6EOsG7brwSSZwlse4bOVGweP
	 rU8HP2ESgkqjTkZXySrRPBsgtlIkAirUbFjXr9oAjKvgrIIqkUtjUQ2zw+hnCVL8BzZfa
	 6KisS+7R/UyQTfFp8czGZTQXANHAwk75VSd/YIzcJHw6MZEZnPRDh4MZ3hyNZE0rsUbQz
	 yI7xfQi/JRFd9/27z96jI5+lziEAx2pdPbpCBOFEFlfYtvpBKIEo5DPa9/IkuUL0H2cwW
	 c/vE4jKBbHvVAwmIu63M7A+/e/1sE7rjn++qhSPZPaB0gN78+bozb9JrTWXT5mGHUxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798590491;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:X-Virus-Scanned:
	 MIME-Version:Date:From:To:Cc:Subject:In-Reply-To:References:
	 User-Agent:Message-ID:X-Sender:Content-Type:Content-Transfer-Encoding:
	 Feedback-ID:X-SES-Outgoing;
	bh=aXf9Ol0fsmbojICg82UttdvD3WaPApb5qcvEOQQ9ueM=;
	b=dPqbrc+mFwtlGJAEhFjPkVT64ZSwdHe7YnrILiqo4dQkzQkOj29uwywzkUgz3lQQiz7x
	 rI8skdkETxoTrU1KYgdzWyyCXLV8MbLt2O5ftHv+LE+rKigTOqtye7N6Sc5ls12EjYoDa
	 oCTqQz4t/a9k1GuQpT0gumpJaiKTwISfpTBIPPheZthn57gJKBhmdSV1wh1ZreIzcIWIG
	 uzR6EwQ4lAKgvj7NlJfOaWRAZffC3jAfhsHSnh/bngHnuK+LZCR0ADBYoID+tsUOmUxqb
	 Wj4D9IzKf8H/GvX7vfUwy+voJZ4sj8uK4SDZmdO2lsmPUQmrKDDV5+uqRIEf8IXdakg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=retsim.com;
	spf=pass smtp.mailfrom=us-west-2.amazonses.com;
	dkim=pass header.d=retsim.com header.i=@retsim.com header.a=rsa-sha256 header.s=abaygg6onarqet2uti4t4yyiczbpngnf header.b=bAzPeo1T;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=eBM9YyGr;
	arc=none smtp.remote-ip=54.240.27.115
Received: from a27-115.smtp-out.us-west-2.amazonses.com (a27-115.smtp-out.us-west-2.amazonses.com [54.240.27.115])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ACB5606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 00:28:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5ACB5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=retsim.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=us-west-2.amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=retsim.com header.i=@retsim.com header.a=rsa-sha256 header.s=abaygg6onarqet2uti4t4yyiczbpngnf header.b=bAzPeo1T;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=eBM9YyGr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=abaygg6onarqet2uti4t4yyiczbpngnf; d=retsim.com; t=1798590490;
	h=MIME-Version:Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:Content-Type:Content-Transfer-Encoding;
	bh=aXf9Ol0fsmbojICg82UttdvD3WaPApb5qcvEOQQ9ueM=;
	b=bAzPeo1TGIw0vaU7cgcC7Oyevevgjw+pzB9wZEOUL2eSuRG1fd67TYIfqc2y3RiY
	1YcaJ1PNPWgxQmMRd+F5RgYF+5kCcoyDcoeqWDrxoxgVXEMDlqE4FIRL0YalxlDbc0h
	3FcJSFlVUwPok3m2TdhyggXiNzwRftnpcedGcJb8=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1798590490;
	h=MIME-Version:Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:Content-Type:Content-Transfer-Encoding:Feedback-ID;
	bh=aXf9Ol0fsmbojICg82UttdvD3WaPApb5qcvEOQQ9ueM=;
	b=eBM9YyGrs25CyMGXUkbyw0+nExxLECbcTcMCiwYMHf70c/hB/SQCIwqobquk+KbC
	IM4C6lnpu0hWWnCp7FhmSh3p62VfFz7ydzNiGUyRj9UaUjkT7fNo49Ut0hY+97W0yxR
	Xb5NxgyclS8JoCKhXdmSVGnOfvrzDAuzgA06wxYc=
X-Virus-Scanned: Debian amavis at 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 00:28:10 +0000
From: lewis@retsim.com
To: Venkat Yadlapati <venkat.yadlapati@yahoo.com>, 
	Jassi Brar <jassisinghbrar@gmail.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>, 
	linux-mediatek@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] mailbox: mtk-gpueb: fix rx_status race and noirq
 suspend IRQ
In-Reply-To: <20261230-upstream-mtk-gpueb-mbox-v1-0-e451d8ded5b2@retsim.com>
References: <20261230-upstream-mtk-gpueb-mbox-v1-0-e451d8ded5b2@retsim.com>
User-Agent: Roundcube Webmail
Message-ID: <010101a2c458e737-bbd0c3d8-31bc-4b90-9880-a84e72c09c63-000000@us-west-2.amazonses.com>
X-Sender: lewis@retsim.com
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Feedback-ID: ::1.us-west-2.jZ+gdeR9TqNTaB6Dq50UPG8S0IjuYZETsFsi7SlhF6Q=:AmazonSES
X-SES-Outgoing: 2026.12.30-54.240.27.115

Hi all,

Adding Venkat at the right address. I had the wrong one on Cc when I
sent this, sorry about that.

Venkat, patch 2 overlaps with the irq_no_suspend flag in your MT6983
mailbox patch. Mine passes IRQF_NO_SUSPEND unconditionally, since MT8196
needs it too, so you could drop the flag if this goes in first. The full
series is here:

https://lore.kernel.org/all/20261230-upstream-mtk-gpueb-mbox-v1-0-e451d8ded5b2@retsim.com/

Thanks,
Lewis
