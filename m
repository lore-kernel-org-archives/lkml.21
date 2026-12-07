Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.115
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796611140;
	b=x3frxQT8oMBaMOiiQdC4qLvEYpHARi0hY4iNPUZLHWRNVQUg+q07HVp+TAaRGHJnxwe9
	 caMV2p52t8Vhg4C0B2jpXMuGqHHJU5IOaDUNH3CxqgexlJ+EC9el4ozHvwbc8BktZpZea
	 /7d6tddz/QDz6lmJlicOXBUrh1vpCcYmIOXCAWiky0wLlKwiRipX/Z7HAIFqfgn58cBsN
	 Y38PhvfWlyYv2MkvTN6yuh+tpYGV+wmgDrVzDZ3Rt0/A9fXx0ZAPWhMG7JTMJ/LG37ESz
	 Ksyt4XVXtjzO13Fm9iADpqd2eJU6nsbN+lS68kr2yqJroXEaHZ0hq29+msUUBrwvw5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796611140;
	h=DMARC-Filter:DKIM-Signature:In-Reply-To:Content-Type:
	 X-Lms-Return-Path:From:Message-Id:Content-Transfer-Encoding:
	 User-Agent:To:Cc:Date:References:X-Original-From:Subject:
	 Mime-Version;
	bh=A76F+Ouoa2cQ0OBmkTAP5db1n9EuCjTZhRsdW2RZJEI=;
	b=Dys2w63wcKw3wiIg982Iqi9TYqqxi5R2zf6hf7MDE+qkeFa/bE1R+aqS+4kNd4vpKtHa
	 Oa/kn86Qaant3IT0otdby6NLM+1dxBD2vqbo56j+RmHH/x9xIekVqoCUab0bSQSypupff
	 5DkcOit0TTZ3HT7SvRnKjBW482z+RklUuH8776bwOPjNfuJZ52QxgM9XYbywE7fR+MpRA
	 NR1PfMDGM58uREx1Sw2y/lzNAerZHE5UUfSkUXfxyQ17j8Bw7vey/Pl8ile8vAtcqgzYs
	 fZ3oE+foO246seIUj1mHikN+BGm80QEKQSX1HpTxQCAC2/+qmRL2Kuxw+YxqpHOky2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=ROyiU+Rk;
	arc=none smtp.remote-ip=209.127.230.115
Received: from va-1-115.ptr.blmpb.com (va-1-115.ptr.blmpb.com [209.127.230.115])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92C3D606A321
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 02:38:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92C3D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=ROyiU+Rk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796611134; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=A76F+Ouoa2cQ0OBmkTAP5db1n9EuCjTZhRsdW2RZJEI=;
 b=ROyiU+RkR9nARyyc2MQsYai2bo2LzcZcG74UkdclLE0shB3ss3J9ORxA7m1OIB2gPNbslp
 S7u3VKub10/e9tvRi1ZZL2tTmTiU8nG2OfHoXjkxzJswt2SvHN1+NcQftaKONKu3detS7g
 sdQgOcneh1nRIfltHzt85zLB78cIV6ec4+z24xEfgO3diD0O808x41Ds3+H+7tzOIHOui4
 rXtgNgLu6781WGD/MyegI1WYEwa0knKYqDNicMQ8mFw+5wFK0oqdLS/gmouf30uShOu8OW
 aeFm3eB7qGk+J77aPulTNUkFhJ8OoTMa+5jOgpjLFL1AhoU5+z1BLiB9odl+5w==
In-Reply-To: <20261206230647.GA1285005@bhelgaas>
Content-Type: text/plain; charset=UTF-8
X-Lms-Return-Path: <lba+26b161c3b+ea257e+vger.kernel.org+zhaogongyi@bytedance.com>
From: "Zhao Gongyi" <zhaogongyi@bytedance.com>
Message-Id: <e70db529-1b80-492a-80ee-8b2c80de4e4c@bytedance.com>
Content-Transfer-Encoding: 7bit
User-Agent: Mozilla Thunderbird
To: "Bjorn Helgaas" <helgaas@kernel.org>
Cc: "Bjorn Helgaas" <bhelgaas@google.com>, <linux-pci@vger.kernel.org>, 
	<linux-kernel@vger.kernel.org>
Date: Mon, 7 Dec 2026 10:38:39 +0800
References: <20261206230647.GA1285005@bhelgaas>
X-Original-From: Zhao Gongyi <zhaogongyi@bytedance.com>
Subject: Re: [PATCH v2] PCI/VGA: Serialize per-file resource counters and target publication
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0

Hi Bjorn,

On 12/7/26 7:06 AM, Bjorn Helgaas wrote:
>    In vga_arb_write(), concurrent 'unlock' on the same client can both
>    pass the zero check and underflow io_cnt or mem_cnt.
Yes, that's accurate. Here, "client" refers to a single open instance
of /dev/vga_arbiter. Please feel free to use your wording in the
commit message.

Thanks,
Gongyi
