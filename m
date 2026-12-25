Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.28
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798200685;
	b=IpzZl3tNTO3SNN3hQiZ5by8kOyZCRL0TUqr2BNYXMkxjR3VpD7Cc1KlbJSxzIxUtvRaq
	 X63KHVfcPJmNRQx6jEjgsmz4zeY/aybabQ5R0xFIxghA8UEz5sqNf5NK82muxFoVcqg5B
	 hwsnYrkET5vDbTuyd3QWgymkbyzytM6cjMb/UKPhGOCRjDyhmhGh0OI1l1Cw95c545I4G
	 QMJ09Ox+Uz8fsVQnFhtqG9JtfC+4UX68MhyOC/mSoDlDoMdiQAgKH3BDuOZG3eoujGRbD
	 1NJefblsTzfzDNXbpFESDu4N5mwpQ6qXxYUVmcZ5vBikpYvObgFCG4Q6IyQD/SBwZhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798200685;
	h=DMARC-Filter:DKIM-Signature:To:Message-Id:Mime-Version:User-Agent:
	 Content-Transfer-Encoding:Cc:Subject:Date:Content-Type:In-Reply-To:
	 Content-Language:From:Received:X-Lms-Return-Path:References:
	 X-Original-From;
	bh=aMfiCbFleXImObe8LdKISjGS/Vfr6Np+Ni/S/ATEgng=;
	b=jzXsHCAIautbRa7SgOUcuqhf545VdLqoq+aFr6eabuQgS3mlFmOms8lURWFVRDrRp+Md
	 eel8DQO1nWxZZTNyJx0J5mY0JpdLKVtreq1q7ZHjbxMd/sOZywiC70PGUtl50poC7Iphv
	 TIc+tSkhv3dcGslpI88tUqfvMUyq/1mmfTC7efA9ulVr25/t+BVEIgWVpgAeGjVdD4VHt
	 lx4azwYjO+HJPf4RIeUDZvvkRFOw0wa2ch8ov/1b4zO/+wfTALWrug4Of33jJFAAvK7A9
	 guD5O85qEMbcgv/lwb66YvPtK8fAy/UvKV3yLcOs8GxFZ2LdVxZxDJJCMtrUlseZ7zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=picoheart.com;
	spf=pass smtp.mailfrom=picoheart.com;
	dkim=pass header.d=picoheart.com header.i=@picoheart.com header.a=rsa-sha256 header.s=feishu2604151535 header.b=EXbTxAq4;
	arc=none smtp.remote-ip=209.127.231.28
Received: from va-2-28.ptr.blmpb.com (va-2-28.ptr.blmpb.com [209.127.231.28])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46BDA606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 12:11:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46BDA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=picoheart.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=picoheart.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=picoheart.com header.i=@picoheart.com header.a=rsa-sha256 header.s=feishu2604151535 header.b=EXbTxAq4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=feishu2604151535; d=picoheart.com; t=1798200679; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=aMfiCbFleXImObe8LdKISjGS/Vfr6Np+Ni/S/ATEgng=;
 b=EXbTxAq4eGhL8ox/tUPQ1mapgivlOOUnU/vqwx6efl2omLeDlmmPsecBM2FqxNUpDkc1+C
 CuGNpjjvujik3m6e9mluGjra5lD38U8drqgvwWuu2/f6ZdMatS36ELmbMjV86uVwapdnS6
 YoAIavway8Q9NyuFuQXHlev1dSjlpnn4VN46PoJrrSACS/6DavE/z5r4johl9BGqSxAkpj
 FPaWz4fpjmziZGIdKp3xAb7FOumqqpSNnl9ZVdtFkXnzkN+tcH2W4lrzju3vGj9S0c3cx+
 hkv7mMBwoZymSY+YUiDEkxxv1PyxbUqKgLB0RgB/XFd77/AreL5Yo7U3uOx0oQ==
To: "yunhui cui" <cuiyunhui@bytedance.com>
Message-Id: <af705779-766f-44f8-8e01-5fd9083cd0d2@picoheart.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Transfer-Encoding: quoted-printable
Cc: <yang.yicong@picoheart.com>, <pjw@kernel.org>, <palmer@dabbelt.com>, 
	<aou@eecs.berkeley.edu>, <linux-riscv@lists.infradead.org>, 
	<conor@kernel.org>, <wangruikang@iscas.ac.cn>, <ganboing@gmail.com>, 
	<alex@ghiti.fr>, <cleger@meta.com>, <geshijian@picoheart.com>, 
	<niehaitao@picoheart.com>, <gaohan@iscas.ac.cn>, <jszhang@kernel.org>, 
	<linux-kernel@vger.kernel.org>
Subject: Re: [External] [PATCH v8 1/4] riscv: Make get_insn public for instruction fault handling
Date: Fri, 25 Dec 2026 20:11:15 +0800
Content-Type: text/plain; charset=UTF-8
In-Reply-To: <CAEEQ3w=HSrZMT9Cwo7fqctHnAErsBLA3dKNEY59f=4L8JMJB5g@mail.gmail.com>
Content-Language: en-US
From: "Yicong Yang" <yang.yicong@picoheart.com>
Received: from [172.16.155.39] ([120.234.49.250]) by smtp.feishu.cn with ESMTPS; Fri, 25 Dec 2026 20:11:16 +0800
X-Lms-Return-Path: <lba+26b2e5d65+9965e1+vger.kernel.org+yang.yicong@picoheart.com>
References: <20261207150604.44872-1-yang.yicong@picoheart.com> <20261207150604.44872-2-yang.yicong@picoheart.com> <CAEEQ3w=HSrZMT9Cwo7fqctHnAErsBLA3dKNEY59f=4L8JMJB5g@mail.gmail.com>
X-Original-From: Yicong Yang <yang.yicong@picoheart.com>

On 2026/12/25 16:47, yunhui cui wrote:
> Hi Yicong,
>=20
> On Mon, Dec 7, 2026 at 11:06=E2=80=AFPM Yicong Yang <yang.yicong@picohear=
t.com> wrote:
>>
>> Currently two places (vector and misaligned load/store) need
>> to get fault instructions for handling and they implement the
>> function separately. This is a common function so make
>> get_insn() public in asm/insn.h for doing this job to make it
>> less fragile and improve the maintainability.
>>
>> Also fix a bug that Bo Gan noticed: get_user() is insufficient
>> in this case since it's possible for the instruction segment
>> mapped as execute-only and get_user() doesn't have permissions
>> to load it. The architecture provides sstatus.MXR for handling
>> this so set MXR when reading userspace instruction. Allow the
>> page fault from get_insn() on execute-only page as well.
>>
>=20
> Could you add a prep patch in the next revision to clear p->thread.sum
> in copy_thread()? A child can inherit a stale SR_SUM bit from its parent
> and restore it on its first switch-in. This predates the series and
> goes back to 788aa64c01f1 ("riscv: save the SR_SUM status over switches")=
.
>=20

It looks like this can happen in the vectorized unsafe_copy_{from, to}_user=
()
path, where a task may be scheduled out with SR_SUM set. I'll include your =
fix
in the series and rebase my patches on top of it.

thanks.
