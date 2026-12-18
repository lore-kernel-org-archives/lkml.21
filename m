Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593937;
	b=Qz5a3entnJzGEkB93R1kG9QlxY9U3R05pLHyrsLUQSJh9ymYsnWYAu+j/4FLfCHlKF40
	 2fQWHxrlrE7pEy4LuzV+GCFZSbRLqIaYDVjHjCsrd8K69tdxVYv4wtxkjzhUgcWuAA8rM
	 PIhCLjn+u09xYruaI4CeC9MzUhK6+qW+Kzs+yO8rmDWr6Z6RSf39VqARSJfBXzHmiEy5x
	 3CU6J1rgjNXSjG3mmw/3C1eLwPURGrm5haBsG+GRfbvzYf07XuPnVqQoxUkBL8Cyd3JQC
	 KeUG6sfYUFmwVN9T+W7sK5qY/vjPhhcYXQaFtCdKJ3H3yy8lzoNaMz1wrmNb2axvMBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593937;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=vY1fkd1NBqzHfrpLwgIWRhN2OJIJT8BMxV9ujfwx8c8=;
	b=BoDfeSx44eAJgSdDSYYF3DD7Rd+w4L0yl1kEHqhUJGsTkSD02NKP2uF1O8qcFiLlL3eV
	 yrGYWWIfwK3kqo12F+G4e7vqbpHmr4jYL65pH5KZsEbaDuysbX3hli96qm9mXdQ8gBqxs
	 OC860vNlD/rsS9MLwMl60d8lNC4lHWVkmEqRHqboq8r84fejK5l/QT+LisSyjd8g9cZsl
	 tdIkR5FOg752x9b7Aq6hCQD3xDwQTNtStjfL/WQjsOZIjGowTscK3DboIg5C7jjnoxhBA
	 O1UeRZwYU/nhDyp8gCUzlUUokOVK8a4fl5bJwVQZNt7B9nTSKosuA6pq1f59WCXNj3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CTRO32DQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF824606A683;
	Fri, 18 Dec 2026 11:38:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CTRO32DQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B2781F000D9;
	Fri, 18 Dec 2026 11:38:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797593937;
	bh=vY1fkd1NBqzHfrpLwgIWRhN2OJIJT8BMxV9ujfwx8c8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=CTRO32DQ+b9fkJ2qt+2DByKIRj5L+kAJ5EosTTU2O6rOTILFzAqJDCujHWQr1cCLi
	 M7DAnc+1IXPgm3fC2slQmjkF3nlpzZCQ0KuOr61PHVcwlhAM1gM/eeLRiKGSwMUc7J
	 Du3Mm8xsYHjueNnIYLx+FxFg/lJYHj0P/4whxDq5IbiY3l0VAjk7PlCTc2tPHlH8Jt
	 0LWXM0mNqbBgPUjgoeX6OI8YOS7kNZFAczaQPbRwvFZdbXkDg34bBPoo8szoh02vKv
	 Ah6fn38cy7nz3gN4sKOtQHVlf+baJ3HOUGCkv6aMMO2LCXS2Pxa1hvz8zwyHKTQv7x
	 6rY7b9UjjhvtA==
Subject: Re: [PATCH net-next v14 09/15] net: ethernet: oa_tc6: Support for
 vendor specific MMS
From: netdev-bot+sashiko@kernel.org
To: Selvamani.Rajagopal@onsemi.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, kuba@kernel.org,
 pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 parthiban.veerasooran@microchip.com, horms@kernel.org, corbet@lwn.net,
 skhan@linuxfoundation.org, rdunlap@infradead.org, richardcochran@gmail.com,
 andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk,
 edumazet@kernel.org, piergiorgio.beruto@gmail.com, willemb@google.com,
 netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
 jerry.ray@microchip.com, ciprian.regus@analog.com
Date: Fri, 18 Dec 2026 11:38:55 +0000
Message-ID: <179759393594.3147.598818995818681089@kernel.org>
In-Reply-To: <20261214-s2500-mac-phy-support-v14-9-75475944266b@onsemi.com>
References: <20261214-s2500-mac-phy-support-v14-9-75475944266b@onsemi.com>
X-sashiko-severity: Medium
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] oa_tc6: unmasked 32-bit vendor MMS read in
  oa_tc6_mdiobus_read_c45()
- [Low] This patch adds a public field, `int vend1_mms`, to `struct
  oa_tc6_quirks` in include/linux/oa_tc6.h.

--

net: ethernet: oa_tc6: Support for vendor specific MMS

This commit adds a vend1_mms field to struct oa_tc6_quirks. A vendor
driver can use it to map MDIO_MMD_VEND1 to one of the vendor specific
MMS values 10 to 15 from table 6 of the OPEN Alliance specification.
A zero value keeps the current behavior, and any other value outside
10 to 15 makes oa_tc6_init() fail with -EINVAL.

> diff --git a/drivers/net/ethernet/oa_tc6/oa_tc6_std_def.h b/drivers/net/ethernet/oa_tc6/oa_tc6_std_def.h
> index ec9a9bb03c0dc..cbc4fd661113f 100644
> --- a/drivers/net/ethernet/oa_tc6/oa_tc6_std_def.h
> +++ b/drivers/net/ethernet/oa_tc6/oa_tc6_std_def.h
> @@ -32,6 +32,10 @@
>  #define OA_TC6_CTRL_HEADER_LENGTH		GENMASK(7, 1)
>  #define OA_TC6_CTRL_HEADER_PARITY		BIT(0)
>  
> +/* Vendor-specific MMS range from Table 6 of OA TC6 specification. */
> +#define OA_TC6_VENDOR_MMS_MIN			10
> +#define OA_TC6_VENDOR_MMS_MAX			15
> +

[ ... ]

> diff --git a/include/linux/oa_tc6.h b/include/linux/oa_tc6.h
> index 32c25b5e2aa37..f34ed8218a7c4 100644
> --- a/include/linux/oa_tc6.h
> +++ b/include/linux/oa_tc6.h
> @@ -86,6 +86,7 @@ enum oa_tc6_quirk_flag {
>  
>  struct oa_tc6_quirks {
>  	enum oa_tc6_quirk_flag quirk_flags;
> +	int vend1_mms;
>  };

[Severity: Low]
This isn't a bug, but should the valid range for vend1_mms be visible
in include/linux/oa_tc6.h?

Only vendor drivers set this public field. oa_tc6_init() treats 0 as
"no mapping", accepts 10..15, and rejects anything else with -EINVAL.
The check uses OA_TC6_VENDOR_MMS_MIN and OA_TC6_VENDOR_MMS_MAX, which
are defined only in the framework-private oa_tc6_std_def.h:

drivers/net/ethernet/oa_tc6/oa_tc6_main.c:oa_tc6_init() {
    ...
	if (!tc6->quirks.vend1_mms)
		tc6->quirks.vend1_mms = -EOPNOTSUPP;
	else if (tc6->quirks.vend1_mms < OA_TC6_VENDOR_MMS_MIN ||
		 tc6->quirks.vend1_mms > OA_TC6_VENDOR_MMS_MAX)
		return ERR_PTR(dev_err_probe(&spi->dev, -EINVAL, ...
    ...
}

The public header already has a block for the table 6 values, and it
stops at MMS 6:

include/linux/oa_tc6.h:
/* Memory map selector (MMS) values as per table 6 in the
 * OPEN Alliance specification.
 */
#define OA_TC6_MAC_MMS1				1
...
#define OA_TC6_PHY_C45_POWER_UNIT_MMS6		6	/* MMD 13 */

The first user in this series, the onsemi S2500 driver, defines its
own S2500_VS_MMS12 in s2500_hw_def.h with the comment "MMS 10..15 are
vendor defined", and passes .vend1_mms = S2500_VS_MMS12 in
s2500_main.c. No later patch in the series moves the range into the
public header.

Would it make sense to move OA_TC6_VENDOR_MMS_MIN/MAX into the MMS
block in include/linux/oa_tc6.h, and add a short comment on
vend1_mms that describes the 0 and 10..15 rule?

[ ... ]

> diff --git a/drivers/net/ethernet/oa_tc6/oa_tc6_main.c b/drivers/net/ethernet/oa_tc6/oa_tc6_main.c
> --- a/drivers/net/ethernet/oa_tc6/oa_tc6_main.c
> +++ b/drivers/net/ethernet/oa_tc6/oa_tc6_main.c
> @@ -618,6 +618,8 @@ static int oa_tc6_get_phy_c45_mms(int devnum)
>  		return OA_TC6_PHY_C45_AUTO_NEG_MMS5;
>  	case MDIO_MMD_POWER_UNIT:
>  		return OA_TC6_PHY_C45_POWER_UNIT_MMS6;
> +	case MDIO_MMD_VEND1:
> +		return tc6->quirks.vend1_mms;
>  	default:
>  		return -EOPNOTSUPP;
>  	}

[Severity: Medium]
With MDIO_MMD_VEND1 now mapped to a vendor MMS, C45 reads of that
MMD go through oa_tc6_mdiobus_read_c45(). That function returns the
raw 32-bit register value as its int result:

drivers/net/ethernet/oa_tc6/oa_tc6_main.c:oa_tc6_mdiobus_read_c45() {
    ...
	ret = oa_tc6_read_register_mms(tc6, mms, regnum, &regval);
	if (ret)
		return ret;

	return regval;
}

phylib expects read_c45 to return either a 16-bit value or a negative
errno. Registers in the vendor MMS 10..15 space can use all 32 bits,
so a register with bit 31 set comes back as a negative int. This has
several effects:

- __mdiobus_c45_read() counts it as a bus error.
- phy_read_mmd() and phy_modify_mmd() callers see a failure.
- phy_mii_ioctl() returns the bogus negative value from SIOCGMIIREG
  to userspace as if it were an errno.

If any of bits 30..16 are set, the result is also outside the
0..0xffff range that callers assume.

This is reachable within the series. s2500_probe() sets
.vend1_mms = S2500_VS_MMS12 and uses phy_do_ioctl_running. MMS 12
holds 32-bit PTP registers such as S2500_REG_VS_PTP_SEC,
S2500_REG_VS_PTPNSEC, S2500_REG_VS_SETNSEC and S2500_REG_VS_PTP_ADJ,
and the last two of these use BIT(31).

Should oa_tc6_mdiobus_read_c45() mask the value to 16 bits (for
example regval & GENMASK(15, 0))? Or is the expectation that only
16-bit registers in the vendor MMS are ever accessed through the C45
bus callbacks? If it is the latter, how is that enforced for the
ioctl path?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214-s2500-mac-phy-support-v14-0-75475944266b%40onsemi.com
