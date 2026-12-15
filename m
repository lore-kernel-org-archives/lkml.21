Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797359262;
	b=dSG8hlSyKPdq9emMu8sIqT/qcq+dvYF87UACjy2pE42uuSMZ9fSueqH5vhSUuk+asNBU
	 ZluzG9UBefSvQdMA+npCq+LmT8hvGJHDTnX8hqJPHh+a7ASSdbDnpQzXHx0A+0Eih4ukJ
	 Os6cMyZVgMAXsp2JhdpUe8n1EIybY49g21Ld29o+fZCGfbmKxpJFgU19GETz8+cFSFl3M
	 WZYoflb6YVx24ZL+ic9iP30isKM48lFqcyibKujmcWC9FAWU+AxDHXCwstgu8xu5SYCnp
	 +cR9F8GFiuGJgfLsa1skwayRWzquGougpVKI66n6xrY0ttYKVoBuxr85A5tUfQfI9qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797359262;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=mL5d1CvGs9D8Hhv4Yli7RSGsMBx8hN7yWskV+N8kzoE=;
	b=N8RjsKbr0lx56lavk8xNZeZbgonEb6o8uBLDt3KA8lI98oS09agsensQRPy60CfFJra1
	 M0pasNie/3g632MIgCaTVUWVKH7p6CwK21BF2eHyI3+SBrKeIaGj0vO3RCCrDvnabZn3Q
	 jJv1NBGODdhmoob+kC0NV4gyKQ86hNFqltGtd0tneOnj/I/fzFPLNRffKaW+ppf6sGvLf
	 wThWdszopEWbz+/Hdf+BbSRusAE7fe6uGLWG45rJ2u2fKHVdqJyAK3zpHCNBalKunhyw/
	 ecdlNsG5BWMWDiUAHds47bSQaD+H+MHl+tYWbb1EwvuPw41CxDe8Txby2QflVXHAz3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=WyyWptTm;
	arc=none smtp.remote-ip=209.85.160.43
Received: from mail-oa1-f43.google.com (mail-oa1-f43.google.com [209.85.160.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DAA5606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 18:27:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DAA5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=WyyWptTm
Received: by mail-oa1-f43.google.com with SMTP id 586e51a60fabf-483c607ccb4so575898fac.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:27:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1797359256; x=1797964056; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mL5d1CvGs9D8Hhv4Yli7RSGsMBx8hN7yWskV+N8kzoE=;
        b=WyyWptTm43eiv4ywFwKRxUajQI7G5gEeiHGRLyoNssYC4jNLIojCJFQnbSuagO2aR2
         MSUoUoKjPM7S4I9NENHak7qk+hxNtd8bGvahRv8xXEiVzAHVsH+RpNqXLAZg0tr/c7E7
         EnIoLD7NMDpbkiRzFmimnrOQ/PIQYMbtPUPCdOplY1EERUZCfXP8iq5iJP4789h78I5d
         txdD82diwr8i99tzTjvEAH2ujKuEKqW4yoUqHspvlxmYitqcyi/edRcmdp3S6J//B4wy
         6sxFfIiDmXKwPbTa8c+yGBjlywaBxo6vZIUIAw0sfzJZKJJ4ARfbpCOjGdD2/XHKMxw6
         iQjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797359256; x=1797964056;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mL5d1CvGs9D8Hhv4Yli7RSGsMBx8hN7yWskV+N8kzoE=;
        b=algYVYwNwzUrgkjVJb0sGJqfdsLTC0Qdt7C/RadT+XS9iv4oyRGrkS/lzwnDEoVERr
         EXaw7izrXYF12jBoipcPJmgLp4imOmFAI8ZzqDKV6we7JKOI7/HZVHcZbnn0C+VEuCKC
         zTJGXrLYOjTWenF50sggrxyiL5AxjhNNCzxTw0MI/6CKNkWXUZybTvgurvbCMMHI4P5N
         aNI67ZPx9JNUnTDC7rPssobjWqHsMyWynPzk3Zs1xdvMnt2TTKD7Huzti3ukdIVsU1LQ
         +3KPbggUyBZU5IkE5VUotASeDZcRbVgtW3qSBnwqh4gyj6paCqtx/nrKyksH0av4LNIy
         D/Eg==
X-Forwarded-Encrypted: i=1; AL+hErFTiikj1CgRn1GOI2T2M605t3zJBhwmYDljowyP2RUw7O7JThZY7WbSMDY6U71aZ3s7UJPrCKRvCJNRyOY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEruCOOAM9bH+d3oTnIVgdl8iX14xPIe3Pb2tE3mLSCHJIXR46X
	SPIuRfTvs32WBYwTS0Ooix5mG3BGg/WdcX7sYgXOqwJuenwR6QEWUsP+HcTCQTEd6co=
X-Gm-Gg: AZFdTZdut/zUG0XTENbqY8bqzv9ke5+Cdk4ASpCfPLQMqhnF8lmieeBnTHlg52GtuuE
	goNCTl0q8DMIKllZvyFMcOhN4yWsSLNQ9MztQzlG8SeJ41vLPAbGkhKAF0JxIxsNx0og/nMkIhk
	YQo+k67IM/8sSMY7DT11WXZlGC6lBTSjWStNO66eU7Sx0J5qzo47qyidUqOGtgeGJTZTZWc2AMH
	ToVKp4ty5yFgAVYGLT7d5g5PAltAIuT0eTClDnrAfmZm14dK7CJgsW4J7IJ6I7zYMooFq0hHD7F
	6KjmzEE53HuQjjlCh6h3wl58PsGSncKcim/h1M4tVTfYUKWsk0/6GT8UqCZwDdLMuriS3TGSU9l
	PGjB4XpO9Tas7SeSXGT6XFyvm2jQVvb8mrnE97F8bj3p0HaZjQJqx3kWFegRNWYqUDSzSVFNber
	AtEmY3u1yVD0VFhoBuD1+IiO8J5AI/GU0p6ETDIqsulCIjfw/0l5wWZkc/fEdidKmQSqQ7sVQXq
	QKs5HoFcrXd7sg9XJIp8FkFueezqGgkcF4ZQ7Gq6ubrGK4sToPrUYKaH+xJscn4H5LmLsxMhtBR
	NgMK/vW4IXq0uGHKUckTz74SJwc14qSgPoKspqWghH4GD1YDqFXBOdcyOSjek/1PBl/TF2AUrEw
	=
X-Received: by 2002:a05:6871:4143:b0:47c:2737:edd0 with SMTP id 586e51a60fabf-508bd783ef2mr479983fac.1.1797359255766;
        Tue, 15 Dec 2026 10:27:35 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506baa1732csm2159065fac.6.2026.12.15.10.27.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 10:27:35 -0800 (PST)
Message-ID: <9649e9e3-62e8-4c8f-a9fb-0a9830f7bf6b@riscstar.com>
Date: Tue, 15 Dec 2026 12:27:34 -0600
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
Subject: Re: [PATCH v5 0/2] PCI: of: update endpoint ranges dynamically
From: Alex Elder <elder@riscstar.com>
To: bhelgaas@google.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org
Cc: daniel@riscstar.com, mohd.anwar@oss.qualcomm.com,
 lorenzo.bianconi@oss.qualcomm.com, linux-pci@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261209191511.2042230-1-elder@riscstar.com>
Content-Language: en-US
In-Reply-To: <20261209191511.2042230-1-elder@riscstar.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

I'm responding here so it shows up related to *this* series, but
parts of what's stated below is sort of independent of the code.
(Some of what follows comes from private conversations I've had
with Rob Herring.)


What we need for the TC9564 (which uses pci-ep-bus) is to have the
assigned PCI addresses for function BARs be accounted for, such that
the address translation specified by devicetree works correctly.
What I proposed works, but I think Rob isn't convinced it's being
done in a properly constrained way.


My conclusion is (aside from the points Rob makes) that the approach
used in the current series could work, but it would be modified so
it replaces the "ranges" property for *all* PCI function nodes
using pci-ep-bus, without attempting to preserve any existing
values.  In this case there would be no special handling for an
empty (or non-existent) "ranges" property.


I'm going to review below key points related to this issue
(in no particular order) to provide context, and I'd welcome
feedback/suggestions/discussion.


First, for devicetree address translation (for MMIO in particular)
to work, all buses up to the root must define a "ranges" property
to define the mapping between child bus address space and parent
bus address space at each level.

If a PCI function has a devicetree node, a pci-ep-bus sub-node
represents a bus, so therefore both the PCI function node and
the pci-ep-bus sub-node(s) *must* define "ranges" properties.

--> This is contrary to something proposed in this series.
     From here forward we will not accept a PCI function node
     having no "ranges" property if it has a pci-ep-bus sub-node.


Second, a devicetree node representing a PCI function with a
pci-ep-bus sub-node has a "ranges" property that has from 1 to
6 items, each of which consists of 8 cells.  Each item has:
     <child_base  parent_base  size>

The child_base field has three cells:
     <BAR_number  0x0  0x0>
The parent_base is a 3-cell PCI address:
     <PCI_flags  0xUpper32  0xLower32>
And the size is 2 cells, defining the size of the mapping
     <0xUpper32  0xLower32>

Both 3-cell addresses consist of an upper cell (BAR number
or flags) and two lower cells that define a 64-bit base
address.

The parent base address is a PCI function BAR address.  A
PCI function can have up to 6 BARs, so the "ranges" property
can have up to 6 items defining how each BAR is mapped.


Third, PCI BAR addresses are assigned at runtime during PCI
enumeration.  In general, it is impossible to know what address
will be assigned to a given function's BAR before its bus
hierarchy has been enumerated.

--> This means a DTS file defining a pci-ep-bus node *cannot*
     in general specify a correct "ranges" property in the node
     representing the PCI function that contains it.

--> Note that there are static platform configurations in which
     the BAR addresses could be deduced.


Fourth, Rob says it is not strictly necessary to preserve a
"ranges" property value that is already there.  But if we
*needed* to preserve an existing value, there's no good way
to indicate it's required.

--> It shouldn't be necessary to preserve an existing "ranges"
     property value, unless an existing devicetree defines one
     using a strange address mapping.

--> I thought it would be best to preserve what's defined
     already (and known working).  I proposed using an empty
     property ("ranges;") to signal that one should be created
     dynamically.  But this differs from the normal meaning of
     an empty "ranges" property.


Fifth, we should not allow devicetree properties to be arbitrarily
changed without having a policy that explains when and why it's OK
to do so.  (Rob made this point, and I'm trying to capture it but
I might be missing or wrong about what he's looking for.)

I suggested that the "ranges" property update could be wrapped in a
"real" devicetree overlay, which got applied when (after) a PCI
domain got enumerated.  It could then be un-done and redone if
the domain needed to be re-enumerated.  (Note that I don't know
PCI well enough to understand what would trigger such an event.)

Rob says there should be a policy, for example, which indicates
where in a devicetree an overlay can be applied.  There should
also be a way to know *when* an overlay should be applied.  And
the kernel should enforce these restrictions.


Rob mentioned three more things.

First, there is an expectation that (most of?) a devicetree
won't ever change.  The kernel might have already read/used
something (*anything*) from a devicetree, and if what was
read *changes*, there is no way to go back and fix things
up to reflect the change.

Second, he suggested that it might be possible to have a given
PCI function *require* being assigned specific BAR addresses.
The DTS file would specify such an address, and the host would
be required to use it.  This might be similar to Open Firmware
doing PCI enumeration and programming BARs.

Another suggestion was that a devicetree overlay could be used
for each BAR (or perhaps each pci-ep-bus?).  Then the BAR
addresses (and "ranges" property value) could be defined/updated
at the time the overlay is applied.


I'd really like to get this series merged, but not if doing
so introduces future problems.  Does this issue suggest future
changes to improve how updates to a devicetree can be supported?

					-Alex
