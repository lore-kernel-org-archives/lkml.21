Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797424275;
	b=ZTmNMItd3ZuDdvKrw3nQBitR0wYuMb+fzlyd2+exJRFZ/9Fk2ue/uL+eJ3I7a/RFnrHb
	 /h614pa8Uqm0pLIxpyAnTCSTBQzcBgCRRbxJmd0/EWDwFwiM1PmbvvCA9qd2YiS4F6Sj8
	 hODvq/oGPgIwyoah316+TOxcB3xwdmTx9+2EEY57puwOlj7ofs1LXZmTeDLrQIXTnCPsf
	 BJfE6q1V5OMGXtPoatX27t9aEsgU1Rf76p0k5sYtwvv/gBj6WNZH1b+GWPL9rD126llPR
	 60qHDPhQLYUL543rXGs68ud1ym2LlEqGMDz8DE8l1ibf9QvnTmi3/hD12jNUrbY/0Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424275;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=6gcUH6iddiUah5VqVG6WmAIp4OAJaOcDPLSqTXRnh0A=;
	b=IU43d88NtIDVPlP4oF2JS5WkQIKawD9Ha3Qx6wH+33t2ZlTQqqMrDEGKRBuqZHxbqx/Y
	 XmDG4IvOb9/D4ieY4OPZfkY63YpDM+2HpuWxPY1or6Vy3J/YkJoynyMMmMcoabXoI6QwZ
	 g2rNT2+SGY150TZ0dtQrYoAkSS2ceyKoty52xOUoYVPEUNIicMhqBkdjRHKva+XiGkdbP
	 we5xsLxDlHGzZEc/CaN+k0WqJte7jOu50mzutD/vYdeOyx0ggoR4np2HSq0depT5xuBV+
	 J+rv0ghYANmxRUOh4xg6jtxy0b3ae43GYJLKLb0VyTTbKh3EojVDm5YdZNwcJlU5pYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=HudryUzn;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5953A606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:31:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5953A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=HudryUzn
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c55410acdb0so270721566b.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 04:31:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797424273; x=1798029073; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6gcUH6iddiUah5VqVG6WmAIp4OAJaOcDPLSqTXRnh0A=;
        b=HudryUznGQ1xUIKqCxUvI3zDE4w2Vfp10keCYhGxMMJdiHEjevAXHmtpuB+PuhQwsa
         pYXhEJQPH6sXPHt6vnL1VfyRi+amZQQf63p9eq37Ia7eONade5nml/yhOZ4sUJi+HPub
         hRBMSJdmeX0n1LYvnQnoLwITNJGRCIvhesHApJNptlS2Vjg8vjC0OH+Tt8OM3srf101o
         SqtKV/hLJE2k3iqqyUMRmOarvVuq7uutmB8YetIegginnOA4BFsGDfru+X2cZ41tWnF+
         B6iBgHuHKUaNRhPU4HtZUw8/TPPe64AV8Qn7Vw4Bhm3vbBS4a7CuVqajWc1jlPDF5I2z
         vI9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797424273; x=1798029073;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6gcUH6iddiUah5VqVG6WmAIp4OAJaOcDPLSqTXRnh0A=;
        b=FD2khZB2h8me9+v4F+dG6OlDEGyDFljScVfZbrGpF9ckTHTmPkhD4uUq8EJ56/ruuZ
         r6xl3T8o5Zv5TH8NrHZRJ0qxdUNXLGLzcLoqJdcv/S0acKA1lq52ZL+e6Zp4uZzH/BUE
         7M9Vvo+Uk9Q0nhUDqShpUItWRU26j1PL4AzNkAw18LJMT4Rsk4INWCAFAJsqYNHwRSL/
         dMjxjsyKUUb4sNDRViiv26Ose5a8ImRHH/Uh2CSxDmQZ0EP4YLFrpJgFsRz8Fnui78QX
         +FJpg4piuJh+p0MU+F5DQ+c2qn0POzl0hxvNN2DvsoVB+MhqxQ9D0i1WJfa7Ss39r2Mn
         mZag==
X-Forwarded-Encrypted: i=1; AL+hErFjtlF3KjGYMiGnSKSYN6bQZgsJ5fVu8D7RmvPnYO1d8Le1S71KCiMfaAI+UwKQnG2MSqb6+H16wz+sKpc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHUojLy8nxTwgj4y3gRKFR8/8xtLJUsnf0Pzf//0TQ3Ca04Vv37
	YyYdLmO7UWmfNcj38oI252YDOsZ+kzNjrnKTmKwgGcstcQxI71L/baQAw6uVMSW7b1k=
X-Gm-Gg: AZFdTZeT2pQazHmPhkROIUBCYh00ZxO9F6jKOlDm9JXThLcicQW7qBjsMz0xBY4G6tE
	NRlbCLA3QccSYU689BTLZ/NGt/eIehs3LZV+DBURc/Jmzhc5DHdp5CfJ2AVJnfK4ZnEeS9HWop+
	SITynNaDKSqRSPeUeRueTln6MFitGLfLPMSTyou1nYu/56ktfDGRTDCLi8Rnh4wTqRuGPG3tzrX
	7O9SKDTBAOCBXy10y8U6YorFdIcBDzi48g0KqxzXv6qQyS1hLqxH5WEn0q19xNDfpRZe4+54TXe
	EmfNmeSDtKhCMpbw+ZdIFyJol1XGdfG/al26pEWELnyq003l1FMLdo2h3fyv4SRckl6MD+NARVz
	i4fEbnOykTZOahJptV9aEcNmN84azDlm7AX3FywCR7N6DTjPP6xCM3RjqIGgWIzXDRjHzEcTG8S
	4eS8xTIcNk1Q4zkiq+/up25z6pWbquTCNkcT+YtkNEgKzqUX+ovWIR5514I9l1XnkpcypqklVFX
	aGLL9aK9HVkWjGApMzCryWXtqdm/ulcldxuTmDLBaogY2zM4vMwoXltFT2Tx8FuaxlB+Cd6/40h
	he/6z3ZI1N8j34faaTV9uN7/ka5QEKCeZHu2WXcjv/2WzNIGYp6wTq74qolHLR4a2FdkMS4DcH8
	gg1YLheivdxk=
X-Received: by 2002:a17:907:3e20:b0:c55:cb9a:e7bd with SMTP id a640c23a62f3a-c56750297a4mr151262166b.21.1797424272481;
        Wed, 16 Dec 2026 04:31:12 -0800 (PST)
Received: from ?IPV6:2a07:de40:8100:0:89a9:fd0e:583d:4a53? ([2001:af0:8000:1409:193:86:92:181])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89efe9sm5256353f8f.20.2026.12.16.04.31.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 04:31:12 -0800 (PST)
Message-ID: <cd54e333-00f3-4145-b377-b640d8cf6d5c@suse.com>
Date: Wed, 16 Dec 2026 13:31:11 +0100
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
Subject: Re: [PATCH v3 2/4] module: Move strong_try_module_get() to module.h
To: Chris Mason <mason@kernel.org>
Cc: rostedt@goodmis.org, mhiramat@kernel.org,
 linux-trace-kernel@vger.kernel.org, linux-modules@vger.kernel.org,
 mathieu.desnoyers@efficios.com, mcgrof@kernel.org, da.gomez@kernel.org,
 samitolvanen@google.com, atomlin@atomlin.com, jolsa@kernel.org,
 ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com,
 memxor@gmail.com, martin.lau@linux.dev, song@kernel.org,
 yonghong.song@linux.dev, emil@etsalapatis.com, ihor.solodrai@linux.dev,
 mjambigi@linux.ibm.com, bpf@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261208005001.15208-1-mason@kernel.org>
 <20261208005001.15208-3-mason@kernel.org>
Content-Language: en-US
From: Petr Pavlu <petr.pavlu@suse.com>
In-Reply-To: <20261208005001.15208-3-mason@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/8/26 10:29 PM, Chris Mason wrote:
> This is a prep patch that allows us to call strong_try_module_get() from
> tracing code.
> 
> The later commit "tracing: Reject event references on coming modules"
> uses it to refuse references to modules that are still loading.
> 
> Signed-off-by: Chris Mason <mason@kernel.org>

Reviewed-by: Petr Pavlu <petr.pavlu@suse.com>

Clearer documentation providing guidance on when to use
strong_try_module_get() instead of try_module_get() will likely be
needed, but this looks ok to me for now.

-- 
Thanks,
Petr
