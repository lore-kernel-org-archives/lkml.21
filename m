Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796610593;
	b=1mjD+btQW4If8/U79W4IqLAeUUW4ZmDy03NRGomYDC0uIkaj68LqwvOj5nuXoFDvKAWw
	 sI0QAnObMpT0v/5R/XY2UWYvUEca4URwqUPOGXRjwhoUtaTMZJIS0ijXEMVtjbXRRxYA7
	 sgj+JtCmrgK/J4aGOLLZbllRNb1hR7TJ9RM+GBCj8pMqN6xPlALJ7sDAwPUv8/LOK19fS
	 n/H77N2/Mc209ZH2jkcFhruPOktPoCdPUvNsWyMK/lAAAt4gDHWHE9KdFRd6XSdiDZKmy
	 qTt6Y5X6O84UbMap+PNHn/MZbSNoSh+Kja9niEo50pwnQrrokKD+rz77R9NNVHxEU3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796610593;
	h=DMARC-Filter:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=Hx/hvit5HLPePeyfun34BvaoLRcY+Dhz0+qnYgKNbEw=;
	b=tLVFDr9c0zlGpkXByqigZTy8pI2pQnRZo8rE/rZOjNGlUI6FMa58ZqfT5N8kSK9/ilJr
	 2x7MMGp3A5XzwVy7NpZeHdLXqGTacgGhgkUjGJqhjeFQpvhd1tWvOAX4B62OrJs3HDXDt
	 NZ5DsEPu4r0XzqdJnDQj7xuvKVY9vL0hIcwoZTGa5+TP08Z1O4x9jgnlNcneMaqIx/b8r
	 iFJZqlFgokJ8X5t/hFoXbxkKBmdbgLwBCd/sPAg4BIuy6QVd7Xvi0bnVKnHYsd+/WCd8I
	 fGvSqt4HD4RFCEp4TJ96BfM6NVqE44qAARkwL+9z7kzRdTAVF9I4x6vQgCGGGsL+EQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Cws51nIC;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 517C6606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 02:29:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 517C6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Cws51nIC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=Hx/hvit5HLPePeyfun34BvaoLRcY+Dhz0+qnYgKNbEw=;
	b=Cws51nIChf2mEsMbzJKOV7TY8tEBCWLLfrF1VBLzvn4JFf+JbdELPLCHo0U0Yc
	ExO4gK2z+dxHN8biN4fHYsPWEt5NeEjNt3Oynd98YVwyPvRomAnB9R9TuN+WZKnP
	FL3TEnITyBfIHdF3R7E1/bgPNttizOdWpP+85RyIoisiU=
Message-ID: <b71ee255-47a5-40b2-b14d-89caa9345a08@163.com>
Date: Mon, 7 Dec 2026 10:29:33 +0800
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
Subject: Re: [PATCH v7 00/31] Report NTFS metadata errors and shutdown through
 FAN_FS_ERROR
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: hyc.lee@gmail.com, liubaolin12138@163.com, ntfs@lists.linux.dev,
 linux-kernel@vger.kernel.org, Xuewen Wang <wangxuewen@kylinos.cn>
References: <20261204074924.3927421-1-wangxuewen_ky@163.com>
 <CAKYAXd_CGFi-5bPk3kQnGinO8pqGy4pV=hJ6qJpiSaaqmPzzOQ@mail.gmail.com>
From: Xuewen Wang <wangxuewen_ky@163.com>
In-Reply-To: <CAKYAXd_CGFi-5bPk3kQnGinO8pqGy4pV=hJ6qJpiSaaqmPzzOQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3fyEMGhZr2ZqTMw--.14114S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Zw1rCr45KFW3WryfWw4rXwb_yoW8GF1rpF
	ZYk390ka1kt3W8Jwn3Jas2va40vFWSgFn8XF15Gw12qrs8GF1qqFWIvayUu3WkuryrKw12
	q3WUK3s3Xr15ZFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0JUFjg7UUUUU=
X-CM-SenderInfo: pzdqw5pxhzv0xbn1qiywtou0bp/xtbC7w7p0msWGg4M9gAA3J



在 2026/12/5 15:26, Namjae Jeon 写道:
> On Fri, Dec 4, 2026 at 4:49 PM Xuewen Wang <wangxuewen_ky@163.com> wrote:
>>
>> From: Xuewen Wang <wangxuewen@kylinos.cn>
>>
>> Report NTFS metadata corruption, failed recovery and shutdown through
>> FAN_FS_ERROR. File events identify the affected base file; volume events
>> cover errors without a safe file reference. Preserve the volume error bit
>> and errors= policy. Before SB_ACTIVE, metadata reporting helpers record
>> the volume error state without queuing an event.
>>
>> Use -EFSCORRUPTED (-EUCLEAN) for confirmed corruption in the updated error
>> paths, both in reports and in failing NTFS operations. Preserve genuine
>> I/O, allocation and unsupported-format errors. Ordinary EOF and missing
>> names or streams are not corruption. Partial-I/O and best-effort
>> operations retain their return semantics; independent recovery failures
>> can report a different errno from the initiating operation.
>>
>> Based on ntfs-next commit 660cb7022966 ("ntfs: map a read past the end
>> of the runlist as a hole").
> Please check Sashiko's review comments:
> https://sashiko.dev/#/patchset/20261204074924.3927421-1-wangxuewen_ky%40163.com
> 
> Thanks.

Hi Namjae,

Thank you for your review.
I will go through the Sashiko comments carefully and fix the issues in 
the next version.

Regards,
Xuewen


