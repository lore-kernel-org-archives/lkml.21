Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874649;
	b=AahQNfUUD1aPNQGWKq/lNtltGHcjw+9zjtMafg6y5S23Z/0v2DNVYx81aKZJfqwvdj9m
	 dTs6gnkNsM9auhtLg1e/dmc7kvf5i3jRRgaKh6OXpdrF9wVTOaZi+Bg/Za9ArDOSDNUvX
	 A28ZDyFDY6vF0vs6U2tSrlt2wlm1QN9Z4BO99cmZTDWu4i2fH1ZDoJnj7tQOB6MKecFOG
	 /O1fHb2Ra32i2AnIz+iDGfUgiMMLfqb2niJ60ZJI/nTkPFGT/38ZCU1mM6NgXfVlpXAGu
	 lu+Idng2qduxtFiMwf5vFD7emKor+4hcWs5aTpIz3vVNTNfR63wE39lzQI9eFJibTrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874649;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=/uK+6a8ruuEC5i1l2ebV4iMMfYnYd9mFS4OhW59vhzU=;
	b=M3XujLNcfm1tc/eyT7O/mUVKx6I+jgjrRwfpAP3Qzi2+d5+7j+sZI61lguBLSBTLVoLT
	 sRtaI4s6G6UB6WzsNlWzhzfEAf55UcDye3tHPiwbDJfXXCvjzPGgP0fTPLipzpwN83Ax0
	 ZApONxuFLB0d0I9/Hr+u2w9T06Z0B9pwlFAUU+toIe5XJV8pvEaB9Yuz8Zs7j8lbpXykn
	 0RPFPNdCHzmjkb3tLNa1OL/8oRxTYc98RFtiQI2PkUU6WdpbTcY0F2Nu0QdfkSlakgCsY
	 yBuWxMDE8TDBYYKC6auZVeoHWzt+8Q85G3dEYbnz9iO+btPVi0UoXUxbdioiiVI5qaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6344C6137B88
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 17:37:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6344C6137B88
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4ef5f92842eso1320119f8f.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 09:37:29 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797874648; x=1798479448;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/uK+6a8ruuEC5i1l2ebV4iMMfYnYd9mFS4OhW59vhzU=;
        b=GnmRN2fT1/Bi2/Ni207ZbUELdxS3N1iYRSqtSpy1veHQbz98XrsYXwlYdZUCEP5F8A
         86bL/NVWGXiUz7sLBYi4RIjVjgJATRfp8T/EE7ulnKjaJslYI6Tq8LK+PB4knIQTMsWk
         dsIQRXLzyAQKGW3v6ttYMHioQgkUG7gJv3utL4dn/HBL82ZE65/0oaAwwugjyQzPw+1q
         rz5OCoUrZ6nYb13ZyWl67AEYem8+j1hYyFGotBKqHTpDNBngvc7LTL07JSrQ1I5GqE10
         rTAXiv79RGXrLY7ER5HuInNXDWcjnlBSL6aLvLDBrIVTYaZfBI2v2zwBN0l6f4e/qLly
         mBTQ==
X-Forwarded-Encrypted: i=1; AL+hErGhzJFhE6843aY/zDNSm8INIpM/yED/OPa555BCPkZz0w1gfmYL7KHB7VTEoSevf7Ctujrof226yotWEhU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFUFJkA6asKdEp84nUHB0bfG/4TJm9jmOP6EFEgjVlIE0eUA87B
	SvhtFmKzKhFuxlwBOtekzVeFz9oQRa0kfdo0S8RTtkTFOuE/dkPhaDCx
X-Gm-Gg: AZFdTZemu/4o+0hYGvXEi7crg+VokXJ6+9LVz6s7pskmxhJ9bIqMI/WF+TBey+CG47h
	KTXoaJgNWoL8i299q4euOWNoBPRpjCyzSWbdb4uhkjKPAz8P4hXJLhqYqy0a7KD2ejqrvYybn/k
	FZ+ZKiYJAFoXyInay2UmiJtCAzKkPEzTWA2bh8rbz+trJGONMe3sdwoC5vdnprMEJb2rp8nXhYL
	CcyRZdSutgE5oUEBGJQkWyMiG83SyK+DTit2dCDzJamUlBFN220frbt3f7COvZwDjJWOlI5m4nh
	L9igHHe1ioKaXMVKF8AqdxSepcPnn2PMa17pS/VEkIX4rwjjued5ijqpr7S/ZG+UpGVjCQqeqvS
	BBqKxtEy68SnH35iECM8Rj5tg6g1dWjS09C4NjQVYtXXxHr013k4g4b60RmFBfH1iGgZqnWBmRX
	k3XfEWtH9nKQU8bbJ7hnX7h2B3DLxoceUuiAdg2w7k6GV1sKGzYchtONO1ykzkFnh5XHjravLLF
	XY6DeD+0G3/JUzi5XoIaLvui55lTjaRY/j6aSVQ78HRHS8XERmGp6rbfsh4zZ9rbXwA0jfhF/HW
	fWJfqq0Z2HOyAbi6df1ktrZ6Rm/g5F/Y2wheK8dLHD3E3Z0XroBvTO7Qmj4JE8e7Ocdyr/1MhQK
	ofPjz/AkWvkBYMII2HqUBH/3i8MFB5sG2Uz7zxLnl5gUVNEXUcjCxIlf/O7cZLMLVY9Y=
X-Received: by 2002:adf:e00d:0:20b0:4ef:f30b:7d8a with SMTP id ffacd0b85a97d-4eff30b7fd9mr2671025f8f.44.1797874647519;
        Mon, 21 Dec 2026 09:37:27 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eeddd15324sm18915545f8f.8.2026.12.21.09.37.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 09:37:26 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Vinod Koul <vkoul@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Mathias Nyman <mathias.nyman@intel.com>,
	Jerome Brunet <jbrunet@baylibre.com>
Cc: Kevin Hilman <khilman@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 00/10] Add USB support for the Amlogic T7
Date: Mon, 21 Dec 2026 17:37:24 +0000
Message-ID: <20261221173724.340681-1-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-266737@kernel.org>
References: <20261213112510.961141-1-tanure@linux.com> <sashiko-outbox-266737@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi all,

On 13/12/26 11:43, sashiko-bot@kernel.org wrote:
> Sashiko has finished reviewing this 10-patch series:

I checked the 8 comments on a Khadas VIM4, with v3 on next-20261215. I do
not plan a v4 for them.

Patches 4 and 5, the controller restarts before the USB 2 PHY on resume:
the order is as described, but it works on the board. In a suspend test
with pm_test=platform the USB power domain was switched off, and the
devices on the USB 2, USB 3 and USB-C ports came back. With runtime PM
the domain was switched off too, and the on-board USB 2 hub was found
again. I did not test system suspend with wakeup enabled.

Patch 10, CLKID_SYS_PCIE_PHY: I restarted usb0 with this gate off. The
USB 3 PHY init passes, and it returns an error if the PHY control
registers do not answer. The port state is the same as with the gate on.
No USB 3 device was connected in this test.

Patch 2, exit and timeout paths: the next init holds the PHY in reset and
sets the port registers again, so it does not depend on the old state.
Unbind and bind of usb0 works.

Patches 4 and 6, dr_mode: only the host role is supported, and the VIM4 is
the only board that enables these controllers. This can change when device
mode is added.

Patch 9, missing Fixes tag: this one is right. The commit is 140f074c3127
("clk: meson: t7: add support for the T7 SoC PLL clock"). I will add the
tag if there is a v4, or it can be added when the patch is applied.

Patch 9 is new in v3 and has no review yet. Jerome, could you take a look?

Thanks,
Lucas
