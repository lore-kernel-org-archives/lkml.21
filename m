Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798722239;
	b=njMT4A1BhnNbuwA4OADyWYpAaachqP0wRDXoq0LubE3G64XtI+sibtCVmnwYUIDWSqN4
	 LjXv80t8g3TJRkdwBgH2gJj6OMUKBv/5u32DSJX0jBAEXVGu5TTAlhxVJByPX7vTsGwUk
	 UyArelSxmQRmUc8Xrs1Tw/JKhmo+eXYE8uNVy3LrHI0Lh5uP62AaMAPf373fVEg4mk8ZK
	 Qsa+sy60gJ0x/Szlc/fbTi+cFNGRelC/3LqY6CKwlFfFlgm1TG/o+Um2sq+vcHk9M+v20
	 H95ZQZ4fxJOf6KBupUrW/ElvGdTIFQax07R8LErofahkUv09hsBc/rp08d74kbpEFJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798722239;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=WPYY8e3gqP6+hh1rVAY/YG3uhY3ZDRMFR/iaE+NZG0A=;
	b=nqNT/EDoQ7TNL5Rv9N4xx3dBrVM+aoH8mCv6Eyk3eijtmMtRlbK/GbS0pxtliYbYhGcN
	 GBH5HdVdjEMYF/I+wmxzCtl8VCxSsBS40HkC2KPIyGNhU+xfJlrtk7BMQDcv9iYjuJP5j
	 z/VTOMmtP8EJWawqWhhU0rqkaEZoPRdMbm7yaQNmrPv2hqjVpce6bC2eFmEAENj6szPTw
	 9xSYsZpCWV0PpwuVQj+tMAys/ZFu2YEW4R5bAtEkG5WC9Sckd9NVdqQjARDxf8Ojzg7Z/
	 OhVLUNmYRq2We+GgYq3wumB/FPTtQb4pNVQ01OV5hokcgzl8ZCyZwBQpHSJIDR5hwkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DlXYB9dg;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 313C8606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 13:03:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 313C8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DlXYB9dg
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4f1506ad89cso2805547f8f.1
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 05:03:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798722237; x=1799327037; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WPYY8e3gqP6+hh1rVAY/YG3uhY3ZDRMFR/iaE+NZG0A=;
        b=DlXYB9dgiNY6SJBWIz5VSC/1YvD/wed4udbt6EyhcL649a131i20zdD6lYQWApgXai
         H3su8dRqz1LvMWfRn3eh1LF2WxasgQDZncMZv1AUVEz4I42yDAzUD7v6aAeKPnIIDS5g
         NT4HrnXndnsYLXtHkqK2c43Dz2t7gwJkKv9ngCuuqA1HYKJXP4lg4xhHidLpoUApo1Ie
         kATrcdDtbntKJR4ChwrTmQ42/m6n/rE4NTDm2lmkRVvYdN4fjg3AT5BkThUADgT9xr0g
         Ln1uSUiMLxe5SLo4gGNe/uJhjtpsmwAIHaewo26A9wgpjRMXTgcCOMn7B3HeQ+1heTSV
         sg1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798722237; x=1799327037;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WPYY8e3gqP6+hh1rVAY/YG3uhY3ZDRMFR/iaE+NZG0A=;
        b=wamLKkHIEs1/HHABDkyZ/HWMuChoapo8pCE4nrSHt9bZv/2Nzg3fF96RDdqkjgPPyc
         ARTuWqJX4Rn+9vuhE2ZLZWEp7ISKR1Pn+wKewxtXvQ/fIvVuG6LmSAZrXAf/L3D2Qmog
         DSXFFF6djSzor9N+fb0YOEehIsHJLknZ8w9ijUOvdrn9NFmVg1Xha08yOHnWAZ6zwI8b
         q2bt2qTOOLIr0RyHoSp5S51FYMH8oA2a/Wxcxjea2xDoUs226Dug32b7P5El2FvllHbM
         6LvwKjZ3yCshO9oDg0iKE99Kv8uUFC8zSIWy4+xfCyxk0s/1ECqmZSSNXsLaeF0dRrqR
         YI5g==
X-Forwarded-Encrypted: i=1; AL+hErHhlSQOd9vSXHVrrGOJP1td0CYZQcP2nIk60hBgp58I4PVtU/fCdA2Q49d/ZWO1/FkvVcrZ6wqBtl7NBG4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEUaidahOXp+xpGkiQoYFqUx7PI6Z1HMawaX/UlDDG911iOMYlj
	Fa8D51dz7c92+tpk8HaMTNu64d8br9bxdIqWDT5ej2IR1z4R/OSU0y/9
X-Gm-Gg: AZFdTZcoWZogprQ3d+/E06V+JcpHuSJJ+0iwp8WJBfnM8E8a92o3iR3HoEdyvmgAtmd
	yT93uv3zVOLTKwI0I4UiHDLAL3FOJ9S5444+CO7cB5JdXJANt3R0cCwNowQpynJtyfpMHp8VOBP
	NiE/k32lOBndLrD+iU+SHByNoWczpxOKN46/7zTpLUhTuJIE6HWjV7F/CfKDypnEsAbZoVag1sY
	pr6iHHMoiQxv4gVloPeiNJHiKS0JgbKBs0PaubwDA5+Z1CuyJbdTblKrCtm8/NoG4hxOuDwv2dy
	/DMbkLJJi6V3k492rc4UWww2Ets++M/IH3G2gurUA1gwlfAhWDXrZZjSZpHmKHN95i5asaVgKYi
	VoXCQTzLoDf1Xyn1okfZ7t2GWO4D4MjQOD2T+qnfuIWO/F0uHEQZnWLHWRZdlCssFTdNQbhxNza
	tRV6KP78YTPkRjfLnTudJYSuX84WDoEbwRsqOM1oIe3Ao9NYWcT8R4loeHiZ0we4yQMqUgLpQad
	w7EuB+kzSAMd68WHc79ql7ge1ho7+H0P2jhnWghubqyzEGfogm9itWnqgMDyq5BGKRYXSoidIgw
	sqAuKq9alNf37TK2zr6jafGvaRSaL9X0wZNY3Q0EDtwk+cZTaDRWkXoFsarLiN/0R77CHnAs+8J
	Bn9ycc5RAwGA=
X-Received: by 2002:a5d:5d09:0:b0:4f1:4e7d:410f with SMTP id ffacd0b85a97d-4f14e7d424dmr38772488f8f.46.1798722237492;
        Thu, 31 Dec 2026 05:03:57 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef510accc5sm77492576f8f.59.2026.12.31.05.03.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 05:03:57 -0800 (PST)
Date: Thu, 31 Dec 2026 13:03:55 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Chuck Lever
 <chuck.lever@oracle.com>, Daniel Thompson <danielt@kernel.org>, Greg
 Kroah-Hartman <gregkh@linuxfoundation.org>, Jason Wessel
 <jason.wessel@windriver.com>, Jeff Layton <jlayton@kernel.org>, Jiri Slaby
 <jirislaby@kernel.org>, Joel Fernandes <joelagnelf@nvidia.com>,
 linux-kernel@vger.kernel.org, Mark Rutland <mark.rutland@arm.com>, Masami
 Hiramatsu <mhiramat@kernel.org>, "Paul E . McKenney" <paulmck@kernel.org>,
 Puranjay Mohan <puranjay@kernel.org>, Randy Dunlap <rdunlap@infradead.org>,
 Steven Rostedt <rostedt@goodmis.org>, Yury Norov <ynorov@nvidia.com>
Subject: Re: [PATCH next 00/11] tracing: Remove trace_printk.h from kernel.h
Message-ID: <20261231130355.7fd497ba@pumpkin>
In-Reply-To: <azY3vdarOoutNWl-@ashevche-desk.local>
References: <20261231105725.293069-1-david.laight.linux@gmail.com>
	<azY3vdarOoutNWl-@ashevche-desk.local>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Thu, 31 Dec 2026 13:08:45 +0200
Andy Shevchenko <andriy.shevchenko@linux.intel.com> wrote:

> On Thu, Dec 31, 2026 at 10:57:14AM +0000, David Laight wrote:
> > Commit bec261fec6d4 moved the trace_printf and trace_on/off definitions
> > out of kernel.h into a separate header, but included the new header into
> > kernel.h.
> > 
> > Very few files actually need these definitions, so explicitly include
> > trace_printk.h in those files (or local header) and remove from kernel.h.
> > 
> > trace_printk() was moved to kernel.h from ftrace.h by 526211bc58c4.
> > tracing_on/off() were moved to kernel.h from ring_buffer.h by 2002c258faaa.
> > (Both on 5th March 2009.)
> > 
> > I'm not sure of the rational for not including trace_printk.h in ftrace.h,
> > but I chose to leave it that way.
> > Pretty much the entire kernel ends up depending on ftrace.h  
> 
> FWIW, there was a discussion on the similar patches
> https://lore.kernel.org/lkml/20260624081806.120105649@kernel.org/
> 
> Did it fall in cracks?
> 

IIRC it petered out, but it was much larger than this set.

David
