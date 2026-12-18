Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576084;
	b=Jeza2Eo4ZwEmuSGwAy4ORPjOSAbIoEmR532TQ7NvwBhstEkSw5TZolRln9pY7x8Wt2nQ
	 J8DeZtvbykk1dd2yvqFrBBzTXzkF8f91/PiogeFrfxIyNZIGwL4bpVB3MmHKaY/Sgqv/R
	 GUgAFc9SfnwgJZuJ7srlAoDmQD2hfnAp6cZDhTDeG67OUgpLSWIua0VmMXjrnw40VmbXf
	 J5mMwS8/zs7qcKEq6C3G6EiW64QAW8czEsPtwIy42B3YL1NV8SXiZwjojsoK2daWJ16AA
	 yR+3BXLLBlvtKi7wzdK7g7hcCezxmrNyyWJx/fPfQEvjp59vnqjXcxX4Ud12n1rBSwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576084;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=qgCJDag5k0RgUQoUmubkcyRziLz8gEyLOsqNJPyft2U=;
	b=u7YqNgKBYAPcYtLnRcgLvdhQyMyvc29d248jrASy6lp9eUcAcvybEiQ0d7Z5cMM1oKQz
	 nGlXZr5LjhTqRcIZsxgn63Z1wSSzFqR9la2sHWiyL5fn0akuvpuLDylIduB3Oky8n8fOE
	 VO9Qlpt5+JdsNveTTM2DZjXo5QrRgL4I5mqXySbeo9tnlSfQqVgOKZHNI0+9Wjko3BsCu
	 RmEdS4Wqw6Rqh7qCFync+bP+bN1jMYWdgMoSeE/REMDbRJiD4Ss26TCf2uNxCr8yZqYjl
	 VTHdyk9kxn8J7Oh19bVtZTTHQjwPCbXviveuwgnHWN0GIsrji5nI0gkEtcqbhDwAoPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OgcfyvYi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A06B606A32E;
	Fri, 18 Dec 2026 06:41:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OgcfyvYi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C0641F000D9;
	Fri, 18 Dec 2026 06:41:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797576083;
	bh=qgCJDag5k0RgUQoUmubkcyRziLz8gEyLOsqNJPyft2U=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=OgcfyvYi/qJMtVNNoVQVSyY0kJRELsn6dREtrDGv6n8W8Ca0vQ0HyASIDzlpeesFq
	 thwZ5l6HFt8yhJbumk9lJPfUzR3+T9ZfN/4cbXC5hWyN4tZp/3Ss+DNFDMS/0iRVCM
	 qjS8BrObZftTXPtNkz/klTPR5R7UEJAbynam7xVn7jkgzauzX6OohgSoLP4aKDqzxs
	 aSxqSpL/bBcobbREMddjlbp24zjdhWBs03dXkDSFAxmL4RnqaGNGL++er6tp/J+xQX
	 kikRFgc+1CbGWVXCnUG3HCWcrHZNZQODvVOZWwWlj9BnQtsVKsCvWEUij4OZErxR0d
	 S18A+JgXaTBgA==
Subject: Re: [PATCH net-next v19 3/6] net: dsa: motorcomm: use GENMASK_U32()
 for mbus phy_mask
From: netdev-bot+sashiko@kernel.org
To: kyle.switch@motor-comm.com
Cc: andrew@lunn.ch, olteanv@gmail.com, davem@davemloft.net,
 edumazet@google.com, kuba@kernel.org, pabeni@redhat.com, mmyangfl@gmail.com,
 horms@kernel.org, linux@armlinux.org.uk, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, david.laight.linux@gmail.com, ming.xu@motor-comm.com,
 xiaolin.xu@motor-comm.com, jianmin.wang@motor-comm.com, wei.zhang@gl-inet.com,
 sijia.huang@gl-inet.com, robh@kernel.org, willemb@google.com, mail@tioan.org
Date: Fri, 18 Dec 2026 06:41:21 +0000
Message-ID: <179757608192.3147.14744080541009223092@kernel.org>
In-Reply-To: <20261215064004.2133749-4-kyle.switch@motor-comm.com>
References: <20261215064004.2133749-4-kyle.switch@motor-comm.com>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The commit message for "net: dsa: motorcomm: use GENMASK_U32()
  for mbus phy_mask" says that "GENMASK_U32() also lets the compiler…

--

net: dsa: motorcomm: use GENMASK_U32() for mbus phy_mask

This patch changes yt921x_mbus_int_init() to build the internal MDIO bus
phy_mask with GENMASK_U32() instead of GENMASK(). With GENMASK_U32() the
explicit (u32) cast is no longer needed. The commit message says there is
no functional change.

> Use GENMASK_U32() instead, which yields a u32 and makes the intended
> 32-bit width explicit. The cast can then be dropped. GENMASK_U32()
> also lets the compiler reject out-of-range masks at build time.

[Severity: Low]
Is the last sentence accurate for this call site?

In yt921x_mbus_int_init(), the high bit passed to GENMASK_U32() comes
from a run-time value:

    max_ports = priv->series->max_ports;
    ...
    mbus->phy_mask = ~GENMASK_U32(max_ports - 1, 0);

GENMASK_INPUT_CHECK() in include/linux/bits.h relies on const_true():

    #define GENMASK_INPUT_CHECK(h, l) BUILD_BUG_ON_ZERO(const_true((l) > (h)))

const_true() evaluates to false when its argument is not a constant
expression, so this check does nothing here.

The width check in GENMASK_TYPE() depends on -Wshift-count-overflow. That
warning only fires when the shift count is a compile-time constant, and
here the count depends on max_ports.

The only thing that keeps the shift in range is the run-time check just
above it:

    if (max_ports == 0 || max_ports > BITS_PER_TYPE(mbus->phy_mask)) {
        dev_err(dev, "Invalid max_ports: %u\n", max_ports);
        mdiobus_free(mbus);
        return -EINVAL;
    }

The code change looks fine. For every max_ports in 1..32,
~GENMASK_U32(max_ports - 1, 0) matches the old (u32)~GENMASK(max_ports - 1, 0).

Could the sentence about build-time rejection be reworded or dropped?
As written, a reader might conclude that the run-time bounds check above
is redundant.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215064004.2133749-1-kyle.switch%40motor-comm.com
