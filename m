Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797102778;
	b=ubQe9lVx16SVrYBu699RKuwHzTZZs66m+84alJVEyyJBAamMb3wfZcPg28/05XlObtoS
	 dCU3hIY2QkgTn4PBgV0kinCQRV88cL5zEJrXPHVeFnBE/PeNTtgeCpX+WqXyDZ4ArDEi+
	 hkcoxSHZz6HT0q16T1UCEfRpwMNklzfrxKwnKPoFfskURPbOodT57EJs22XDJjgT/g4yZ
	 M4p8ZDclkqcEuUkTtN0izH6AYC0DAjvsIWKMhZbm6xDVwKOuxMGn7x3P7kX2g3WDhhhoR
	 apOi4QS58E+IqU/a5i0QRyYVWWnhYt2ArNAQ37dU8w3+zYpq3anKqtgTKdhPmTf+xIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797102778;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=e9Cx0HSlpQYKaeuteKUuXEvZV34DvuZTiNBbNxibOj0=;
	b=KS4H9pCujo7KXjPmRDlvzVPTGC83ZUTuDqM+io1zGj20nJ/ugESqF7cTP0Rp4PZnN/a3
	 3c/522Jix9ajm9Z8zkeIoMME2/cfaKM8pYt7v/dhYHWESdzPUvTIpoYuFZYCAhDVZ4OeU
	 sxfGwBoqSdW31MKCIPqLZP0gUwUoGVsCkuhUzM6IzZp7P1XhMxY1Q2VaygPIfs2uNk38X
	 LK8L7BR17Gl+fovx/eh1IeZvZbCMOSDrAAfJobSwVXEE4elnoymqFmaHOI9wmXchGhvqa
	 ptt8sIafpvYQrogu0zNSxim/pJ1g2ss5VxYnQUtsVIYS81KWz7G96pWrjBU1V5+aNeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="i+GHZ/Un";
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B848F606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 19:12:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B848F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i+GHZ/Un
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc28257948so18032255e9.3
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 11:12:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797102776; x=1797707576; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e9Cx0HSlpQYKaeuteKUuXEvZV34DvuZTiNBbNxibOj0=;
        b=i+GHZ/UnaWZNNnT9UY4sutvnf0J97lFF0EZbeOq2nfClGhLUEMDfBSPGixpx03VYH1
         2e0xlvOgDYYSrqWOgjPFmUZe4ptZZFIjqCS3nyEQuHv8wRMospks25UumlbfnaGy9jVB
         s8VznIsOrGT52/SaTrcvvPdjLD0jHWtdUNBb1LNW7WAdkShf4l8crKJc5uW7qBbkT7pg
         nR53WgVejLjhESTBcM0omDLHkvZvtpGX3cClQykNIFAHCv+l81hsupev6A34ZjdTBdaZ
         T5AFeOEx6bP3YKVeIXPTgIoY0muifMFjRZ+p/1H2RgdBJgOGqrIwcveKBcTfIm8zp2/S
         7OdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797102776; x=1797707576;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e9Cx0HSlpQYKaeuteKUuXEvZV34DvuZTiNBbNxibOj0=;
        b=fY3gBHvFaadP6SH+k8Z6jboBgRHVpOIR/JG6xIopfVbe4m4Gb2mz2McGikvzcBFsye
         Y5J4dVuTX96QEAhnhmDc3xWkV54E0t/F1atMGQqRR41k4piKpnKtk6SVAQt48COWEdKH
         dybMHlOz8UMH0niAQWF6d1uyPhsxvCHS1ZOvEIXjisYLcLFwKfN2tmACVPoZguMYFfTx
         CGNqKhbhLxQAInI4Pk4fC2fgiou1q047RukEZNf2LZ/RktqQ6f5aRg2yDyXf2T0lAerV
         fIqlk8KWIqagGpIa4pSHLE5ceOboSQviIY+WeGr9roNM7TuXNHl8lHn6ZhQQT4RpmLCL
         KblA==
X-Forwarded-Encrypted: i=1; AL+hErELEbV/X+JId6n6DLbzji4nZ4EjGTMrQSE7tHLHfePCB10h5Zr4Xbiw9ZpMDFDDXHlyLCRFhXx2nefSrjc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/WPkJQcXtZWmmAtaSgqvNGhzJHwlihO70zGqeZYI90EjyxKhLd
	8bUW7q+1GDC9mOCGg1x3FsjBms8Z/cbaiecnxKFuND1RtP8i61EM25FX
X-Gm-Gg: AZFdTZc/BVCl3RMJdpzrifZfpR1gg5aLVwgcuPnSLCuAn1OlYAQO+6Z5Dv3zk2tdzXW
	Ih4K4h7jeXv/4T1QViUr0opaKn7ySoQ0zgEgIiFspMgyHqXaZwuKGDJfFLbWm0yw+w09ecC6PMl
	LDQRHC8URy0jyOqG5/l5GukVsnbuBhI2kmhXVBtgx004UO36V1FKHPGxsRcm0mZSW17XC+VTT80
	XlTDGNan7fNhFjs/o3y6uY7JxImj3FgqBa+mz+uySjj5b0nq89WUeNiJwzRTulkjWA8c7SuRsqW
	8nwOdtKatiJAMDjV5IQMoiQypG36LC0F5W3A+OUA6W+sAXE5obhlsomyOAMFV0q7+xSgQ89Pign
	/ZlBWRu6bhTVxRp8kwmaXl/PyiUMBcNIdEZdvCPMfmGtU2+KMDvPg7AFOMI7d6n7Rg7orwhZzkN
	KSa2hdWxXIX1oE1yPU40DKkx0458KS+m7PXOZ1URrVbzdoQ9LywgNRL37QHQ0jrJ+KkC4xsiAcU
	YqTY1info79LjhZ8gp3gwiPiaTtthjzP+Wqg92lPZqrwt6vOdh/I5Gz3YWvY/Q0x9dOYWz/PvVq
	DmWlNrVhOm7EyxAirdiGFaxp6JsmGL+bo4lTaX3tJxUhX1Jl7+vHM81EWqEni/jQGMO/uHOcx/u
	XoLvb7A==
X-Received: by 2002:a05:600c:3b86:b0:4bc:33bf:4a0 with SMTP id 5b1f17b1804b1-4bc34ce4b4cmr48913425e9.2.1797102776061;
        Sat, 12 Dec 2026 11:12:56 -0800 (PST)
Received: from [172.20.10.2] ([212.163.32.123])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e61b3ff60asm167969f8f.20.2026.12.12.11.12.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 11:12:55 -0800 (PST)
Message-ID: <a5b58b03-584c-45c5-800d-9cedc97c4b63@gmail.com>
Date: Sat, 12 Dec 2026 11:12:51 -0800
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
Subject: Re: [PATCH v2 5/5] Documentation/ABI: Add sysfs-class-amd_hsmp
To: Erwan Velu <erwanaliasr1@gmail.com>,
 Naveen Krishna Chatradhi <naveenkrishna.chatradhi@amd.com>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 Hans de Goede <hansg@kernel.org>
Cc: Carlos Bilbao <carlos.bilbao@kernel.org>,
 Muralidhara M K <muralidhara.mk@amd.com>, Suma Hegde <suma.hegde@amd.com>,
 Muthusamy Ramalingam <muthusamy.ramalingam@amd.com>,
 platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org,
 Erwan Velu <e.velu@criteo.com>
References: <20261116155147.769630-1-erwanaliasr1@gmail.com>
 <20261116155147.769630-6-erwanaliasr1@gmail.com>
Content-Language: en-US
From: Carlos Bilbao <carlos.bilbao.osdev@gmail.com>
In-Reply-To: <20261116155147.769630-6-erwanaliasr1@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/16/26 07:51, Erwan Velu wrote:

> From: Erwan Velu <e.velu@criteo.com>
>
> The per-socket HSMP attributes are only described in
> Documentation/arch/x86/amd_hsmp.rst, and have no entry in
> Documentation/ABI/.
>
> Document /sys/class/amd_hsmp/socketX/ and its attributes as the
> interface for userspace, whichever driver probed. The historical
> /sys/devices/platform/AMDI0097:0X/ and
> /sys/devices/platform/amd_hsmp/socketX/ locations keep working.
>
> Assisted-by: claude-opus-5-5
> Signed-off-by: Erwan Velu <e.velu@criteo.com>


Acked-by: Carlos Bilbao <carlos.bilbao@kernel.org>


> ---
>   .../ABI/testing/sysfs-class-amd_hsmp          | 120 ++++++++++++++++++
>   MAINTAINERS                                   |   1 +
>   2 files changed, 121 insertions(+)
>   create mode 100644 Documentation/ABI/testing/sysfs-class-amd_hsmp
>
> diff --git a/Documentation/ABI/testing/sysfs-class-amd_hsmp b/Documentation/ABI/testing/sysfs-class-amd_hsmp
> new file mode 100644
> index 000000000000..32da798dd2ad
> --- /dev/null
> +++ b/Documentation/ABI/testing/sysfs-class-amd_hsmp
> @@ -0,0 +1,120 @@
> +What:		/sys/class/amd_hsmp/socketX/
> +Date:		November 2026
> +KernelVersion:	7.5
> +Contact:	platform-driver-x86@vger.kernel.org
> +Description:	One directory per CPU socket exposing the AMD Host System
> +		Management Port (HSMP) per-socket attributes. X is the socket
> +		index, starting at 0.
> +
> +		The directory is a link to a device whose parent is the device
> +		of the driver that probed the socket, so the attributes below
> +		are the same whichever driver is in use:
> +
> +		- ACPI driver:
> +		  /sys/devices/platform/AMDI0097:0X/amd_hsmp/socketX/
> +		- plat driver:
> +		  /sys/devices/platform/amd_hsmp/amd_hsmp/socketX/
> +
> +		The historical /sys/devices/platform/AMDI0097:0X/ attributes
> +		and /sys/devices/platform/amd_hsmp/socketX/ (now a symlink to
> +		the socket device) keep working.
> +
> +		On client platforms, only smu_fw_version and protocol_version
> +		are visible.
> +
> +What:		/sys/class/amd_hsmp/socketX/metrics_bin
> +Date:		November 2026
> +KernelVersion:	7.5
> +Contact:	platform-driver-x86@vger.kernel.org
> +Description:	(RO) Binary HSMP metrics table of the socket, as defined by
> +		struct hsmp_metric_table in arch/x86/include/uapi/asm/amd_hsmp.h.
> +
> +		Only supported with HSMP protocol version 6. On protocol version
> +		7 and later, a read returns -EOPNOTSUPP and the table must be
> +		read with the HSMP_IOCTL_GET_TELEMETRY_DATA ioctl on /dev/hsmp.
> +		lseek() is not supported, the whole table is read at once.
> +
> +What:		/sys/class/amd_hsmp/socketX/smu_fw_version
> +Date:		November 2026
> +KernelVersion:	7.5
> +Contact:	platform-driver-x86@vger.kernel.org
> +Description:	(RO) SMU firmware version, as "major.minor.debug".
> +
> +What:		/sys/class/amd_hsmp/socketX/protocol_version
> +Date:		November 2026
> +KernelVersion:	7.5
> +Contact:	platform-driver-x86@vger.kernel.org
> +Description:	(RO) HSMP interface version.
> +
> +What:		/sys/class/amd_hsmp/socketX/c0_residency_input
> +Date:		November 2026
> +KernelVersion:	7.5
> +Contact:	platform-driver-x86@vger.kernel.org
> +Description:	(RO) Percentage of cores in C0 state.
> +
> +What:		/sys/class/amd_hsmp/socketX/prochot_status
> +Date:		November 2026
> +KernelVersion:	7.5
> +Contact:	platform-driver-x86@vger.kernel.org
> +Description:	(RO) 1 if the processor is at its thermal threshold value
> +		(PROCHOT asserted), 0 otherwise.
> +
> +What:		/sys/class/amd_hsmp/socketX/ddr_max_bw
> +What:		/sys/class/amd_hsmp/socketX/ddr_utilised_bw_input
> +What:		/sys/class/amd_hsmp/socketX/ddr_utilised_bw_perc_input
> +Date:		November 2026
> +KernelVersion:	7.5
> +Contact:	platform-driver-x86@vger.kernel.org
> +Description:	(RO) DDR bandwidth of the socket:
> +
> +		==========================	=================================
> +		ddr_max_bw			Theoretical maximum, in GB/s
> +		ddr_utilised_bw_input		Currently utilized, in GB/s
> +		ddr_utilised_bw_perc_input	Currently utilized, in percent
> +		==========================	=================================
> +
> +What:		/sys/class/amd_hsmp/socketX/mclk_input
> +What:		/sys/class/amd_hsmp/socketX/fclk_input
> +Date:		November 2026
> +KernelVersion:	7.5
> +Contact:	platform-driver-x86@vger.kernel.org
> +Description:	(RO) Memory clock (mclk_input) and fabric clock (fclk_input),
> +		in MHz.
> +
> +What:		/sys/class/amd_hsmp/socketX/clk_fmax
> +What:		/sys/class/amd_hsmp/socketX/clk_fmin
> +Date:		November 2026
> +KernelVersion:	7.5
> +Contact:	platform-driver-x86@vger.kernel.org
> +Description:	(RO) Maximum (clk_fmax) and minimum (clk_fmin) frequency of
> +		the socket, in MHz.
> +
> +What:		/sys/class/amd_hsmp/socketX/cclk_freq_limit_input
> +Date:		November 2026
> +KernelVersion:	7.5
> +Contact:	platform-driver-x86@vger.kernel.org
> +Description:	(RO) Core clock frequency limit of the socket, in MHz.
> +
> +What:		/sys/class/amd_hsmp/socketX/pwr_current_active_freq_limit
> +Date:		November 2026
> +KernelVersion:	7.5
> +Contact:	platform-driver-x86@vger.kernel.org
> +Description:	(RO) Current active frequency limit of the socket, in MHz.
> +
> +What:		/sys/class/amd_hsmp/socketX/pwr_current_active_freq_limit_source
> +Date:		November 2026
> +KernelVersion:	7.5
> +Contact:	platform-driver-x86@vger.kernel.org
> +Description:	(RO) Sources of the current active frequency limit, one name
> +		per line, among: cHTC-Active, PROCHOT, TDC limit, PPT Limit,
> +		OPN Max, Reliability Limit, APML Agent, HSMP Agent.
> +
> +What:		/sys/class/amd_hsmp/socketX/pwr_current_active_freq_limit_source_raw
> +Date:		November 2026
> +KernelVersion:	7.5
> +Contact:	platform-driver-x86@vger.kernel.org
> +Description:	(RO) Sources of the current active frequency limit, as a
> +		hexadecimal bitmask (e.g. "0x0003"). Bits 0 to 7 are, in order:
> +		cHTC-Active, PROCHOT, TDC limit, PPT Limit, OPN Max, Reliability
> +		Limit, APML Agent, HSMP Agent. The bit assignment comes from the
> +		HSMP specification: new sources are only appended.
> diff --git a/MAINTAINERS b/MAINTAINERS
> index ccbcdc0799b9..1e23f4e5c902 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -1193,6 +1193,7 @@ M:	Naveen Krishna Chatradhi <naveenkrishna.chatradhi@amd.com>
>   R:	Carlos Bilbao <carlos.bilbao@kernel.org>
>   L:	platform-driver-x86@vger.kernel.org
>   S:	Maintained
> +F:	Documentation/ABI/testing/sysfs-class-amd_hsmp
>   F:	Documentation/arch/x86/amd_hsmp.rst
>   F:	arch/x86/include/asm/amd/hsmp.h
>   F:	arch/x86/include/uapi/asm/amd_hsmp.h
