Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.171.160.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797039500;
	b=YEUyMcPwjQ5LkWlLiwQm3Uv0tXZOmnYUGFpnqrXiKD7AX/luZz26LpcwdLlRqUzhHFbe
	 O0c1Ye15I7Q+6Ly5C3vZWzMY0qrM866CtrHWNmssF4rKEFClHgGDYauzOl6AOkQ1SV/wz
	 1VEQpMuve6DK2xb5bLJroH41FdwX7k+8aW0KFIAAHN6CL4t9IPt1nA2dFYzt5UoRJzsXZ
	 jLzOSVdEDdCMb6sSaNdpIN1/W84bzCkIATOgR+e5I8SpXVyiKgkT5CkPpeKKOokF7HaAs
	 jPCq+kEO7M+GVK5V1+UmYZVO+8jG1jv9t2oC+wXdWQ0cQQXbFMMSGbM9z/ts2Z+7E6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797039500;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=UqxQwm+MdlcioDf7A0w7u8QPY+fGA/9gJBBwn2NAMgg=;
	b=41Wbe4xpI9GXhDRFoAnqEbAcBT5lBxsw23KZ9ShEJPJEts5OzN4BriiJRRTMrrujw9eE
	 6HhK8FbwQ6xsohTEKt34zdRi8ViBPnhf3R+yFUhOOewseIEfugvy+TISThQt1ZaWfEhAo
	 f9q/BW7xkUiUr1njBlZj6FKElEXf/M+I3ZZfCBnvBQxRFmd+JNCjeqcPEKbUnEPTJ4jLs
	 hor5DZRKu3qaW/+TbGo1taAIxA9vciC5Qhatyb3MeZuij9RtnxqP3FIRpO8dBBGMnKTKf
	 VMfIkDL+1Shc654HHj8lfamP6Vj46zQ6h1y+5lltMI7ZIc87KldzkqygkrrWZjx8wnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.parknet.co.jp;
	spf=pass smtp.mailfrom=parknet.co.jp;
	dkim=pass header.d=parknet.co.jp header.i=@parknet.co.jp header.a=rsa-sha256 header.s=20250114 header.b=gkWsnrsZ;
	dkim=pass header.d=parknet.co.jp header.i=@parknet.co.jp header.a=ed25519-sha256 header.s=20250114-ed25519 header.b=mtqKgAmC;
	arc=none smtp.remote-ip=210.171.160.6
Received: from mail.parknet.co.jp (mail.parknet.co.jp [210.171.160.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8E66606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 01:38:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8E66606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.parknet.co.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=parknet.co.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=parknet.co.jp header.i=@parknet.co.jp header.a=rsa-sha256 header.s=20250114 header.b=gkWsnrsZ;
	dkim=pass header.d=parknet.co.jp header.i=@parknet.co.jp header.a=ed25519-sha256 header.s=20250114-ed25519 header.b=mtqKgAmC
Received: from ibmpc.myhome.or.jp (server.parknet.ne.jp [210.171.168.39])
	by mail.parknet.co.jp (Postfix) with ESMTPSA id 8A96420BD285;
	Sat, 12 Dec 2026 10:38:17 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=parknet.co.jp;
	s=20250114; t=1797039497;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=UqxQwm+MdlcioDf7A0w7u8QPY+fGA/9gJBBwn2NAMgg=;
	b=gkWsnrsZHzWAqEYnUcN7t2MIWO7TgX+qz2poJzHlS4jmhVjw/GZtRpnY4v//3sqLkJXFQ9
	TbVsu0tWyCuhQcKluihGLN9co6Ys3mhpgTp52+K9CRcpQK6CYYtMU+O3UuJP1rx3b2JcHZ
	oribKWyWbiA9pcs7TWzYmWWXtNUdZurngIlaYWaepaWeM9pdDtEDgzwsAxF6hw9nlDtEE1
	JfzjICyDp2yyH56Goh347oHYxdla574JkCYhFzhT3/rDj+g8lm52LJal/UTtZG5B/gG0AZ
	izRUegm6F6tXsHKY3SU0uSl7WZUspfbqJNjaj5I4OYOxexK4Xf+YBkZj47M4gA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=parknet.co.jp;
	s=20250114-ed25519; t=1797039497;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=UqxQwm+MdlcioDf7A0w7u8QPY+fGA/9gJBBwn2NAMgg=;
	b=mtqKgAmC6EheDqY04S8ghOKXZC4DGsfdaq+SI0LQ2rtnKBoD6Fqpu/Tr3XtUatm9mXIh60
	JjC3I+jJLGsLMhBg==
Received: from devron.myhome.or.jp (devron.myhome.or.jp [192.168.0.3])
	by ibmpc.myhome.or.jp (Postfix) with ESMTPS id 14911E0008B;
	Sat, 12 Dec 2026 10:38:17 +0900 (JST)
Received: by devron.myhome.or.jp (Postfix, from userid 1000)
	id 0B71722000E2; Sat, 12 Dec 2026 10:38:17 +0900 (JST)
From: OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>
To: Shawn Shao <shawnq1@163.com>
Cc: linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] fat: zero the unwritten EOF tail once
In-Reply-To: <20261211213715.1869459-1-shawnq1@163.com>
References: <20261210151312.577309-1-shawnq1@163.com>
	<87v750mnhh.fsf@mail.parknet.co.jp>
	<20261211160914.1801645-1-shawnq1@163.com>
	<874icjwpt0.fsf@mail.parknet.co.jp>
	<20261211213715.1869459-1-shawnq1@163.com>
Date: Sat, 12 Dec 2026 10:38:17 +0900
Message-ID: <87zeubuvli.fsf@mail.parknet.co.jp>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Shawn Shao <shawnq1@163.com> writes:

> Hi Hirofumi,
>
> `fat_write_begin()` does not clear the tail in this case. It calls
> `cont_write_begin()`, which calls `cont_expand_zero()` to clear a gap from
> `mmu_private` to the write position. The old `i_size` and `mmu_private` are
> both 200, while the write starts at offset 196. Since both positions are in
> the same page and the write starts before `mmu_private`,
> `cont_expand_zero()` returns without clearing data.
>
> The write ends at 212, inside the already allocated 512-byte block.
> `cont_write_begin()` rounds `mmu_private` from 200 to 512 for allocation
> bookkeeping; that does not zero the rest of the block. `block_write_begin()`
> reads the partially covered block, and the write changes `[196, 212)` while
> leaving `[212, 512)` unchanged. `generic_write_end()` then publishes the new
> size of 212.
>
> To reproduce, the image builder creates a FAT16 image whose directory entry
> has size 200 and whose allocated data block contains `0xa5` after EOF.

Hm, can you make this situation without handcrafting image? Sounds like
this corrupted already?

Thanks.

> As uid/gid 1000, write 16 bytes at offset 196, call `ftruncate(fd,
> 512)`, then remount and read `[212, 512)`. The unpatched QEMU/KVM run
> returns 300/300 stale `0xa5` bytes. With v2, the same run returns
> 0/300 nonzero bytes.
>
> The image builder, trigger, verifier, kernel configuration, and baseline and
> patched logs are in the reproduction Gist:
> https://gist.github.com/shaos26/312557b21afd56473b5fa6a020407d76
>
> Thanks,
> Shawn
>

-- 
OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>
