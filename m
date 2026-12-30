Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798613280;
	b=RbxLZABTfHZ2ZkZCXmCZccQuzwMpjlCr6NnIRPTeQieREzsBGkk0ytY+V2+7++6N0awO
	 DPZRH/T8ZYmlNkw0NVKa39+BUVqlKOGj3xUzYIrp/vp0XlEORGAY8mYxs4+ssIhclvU36
	 XcTRLr6f4fQAQ/d+az3+4qZNR/5fgytHGeYCwwbcAE8K0rm4CO63aXM6AgUFpALBmgvL2
	 uOqScQuyDaxrc70ibU5M/3u9lOc5oD8LGDdVv/NuetIratNwebNotuCrYg0c1LVE0OVj6
	 O7uS6MNHc0TWliwtX4vVuXwqtAXdpMluIShLoarPof8uQG+O8KKnnG88adpA5pYW9zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798613280;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=wdEpYxq3v6sNYBS5z5JEZTmagzSeTR4l7QKqRBUvSNY=;
	b=mbl+nul224yEtKrQXjDrZ/p/h8GKn76/9QQ9iB4AcmRrf8vXwYzXpID64l6/HQCS4Df6
	 IyQHESKs6MlAioDklhW9vUJ8CCpMYIDbZcUWop1d8EQzlZHrBsemIYtx8EBuw/8knG/jV
	 byKZDdpYCJfp31/im0xfjg4pNqxeXxJGbDG2z3y1bB4cq2VfNfqjevM1CBdw3Yo96lANP
	 ZZ9ETeK+TgDkBV1Yrnd7bWxqjnSBA2PqOl34gtRN9uxgsJJTAeaKG9ByE+wnMLvrzxn6K
	 DIjFHl+OtxX/UKTH7MgXmfvwPNI6y3NCPbcQcaRPbZNEAHjdjnHYp4UcmfgsrVbPZAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=QutXRQNo;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 904F2606A31F;
	Wed, 30 Dec 2026 06:47:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 904F2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=QutXRQNo
Received: from [192.168.0.7] (unknown [52.172.102.187])
	by linux.microsoft.com (Postfix) with ESMTPSA id 8889120B7167;
	Tue, 29 Dec 2026 22:47:51 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 8889120B7167
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1798613274;
	bh=wdEpYxq3v6sNYBS5z5JEZTmagzSeTR4l7QKqRBUvSNY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=QutXRQNoYQDNxWL4tonERIQSbcz8n5MOk7HIOUZOkMPJOZ8zxbzxotfWNSJcXb4U1
	 s9UCzuhIBUS0jHCWIawyzURFaWEPPt1fIdKoqZ3TI/O8S1HEicDxfdxvl+xoTm5Fgn
	 9eefbPv31tT4z8KoQJROeTZJNdBjq5Ts/u6ypC04=
Message-ID: <c03c5434-829c-43fa-aa0f-fe1be1f74d8e@linux.microsoft.com>
Date: Wed, 30 Dec 2026 12:17:53 +0530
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
Subject: Re: [PATCH v7 2/6] EDAC/versalnet: Add bounds validation in
 rpmsg_cb()
To: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>,
 linux-edac@vger.kernel.org
Cc: git@amd.com, haydenrinn@microsoft.com, shubhrajyoti.datta@gmail.com,
 srivatsa@csail.mit.edu, michal.simek@amd.com,
 Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>,
 Borislav Petkov <bp@alien8.de>, Tony Luck <tony.luck@intel.com>,
 linux-kernel@vger.kernel.org
References: <20261229074327.1526185-1-shubhrajyoti.datta@amd.com>
 <20261229074327.1526185-3-shubhrajyoti.datta@amd.com>
Content-Language: en-US
From: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
In-Reply-To: <20261229074327.1526185-3-shubhrajyoti.datta@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 29-12-2026 13:12, Shubhrajyoti Datta wrote:
> Add bounds checks on the firmware-supplied offset, length and
> total length before rpmsg_cb() uses them to index mc_priv->regs[]. It also
> requires the offset to match the data accumulated so far in a split
> message, and discards the whole message when validation fails.
> 
> Reject messages shorter than the fixed-size header fields
> (ERROR_LEVEL, ERROR_ID, TOTAL_ERR_LENGTH, MSG_ERR_OFFSET,
> MSG_ERR_LENGTH) before any of them are read.
> 
> Reject messages shorter than cdx_dword size and check for the
> minimum size for DDR errors.
> 
> Cc: stable@vger.kernel.org
> Fixes: d5fe2fec6c40 ("EDAC: Add a driver for the AMD Versal NET DDR controller")
> Reviewed-by: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
> Signed-off-by: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
> ---
> 
> (no changes since v6)
> 
> Changes in v6:
> Add reviewed by tag
> reordered from 4/7
> 
> Changes in v5:
> Adapt to the variable change to dtype from dt
> update the return type
> Add a typecast for the len check
> 
> Changes in v4:
> Reorder to 4/7.
> Check the received length against the RPMsg buffer (header and payload).
> Check offset + length against total.
> Treat offset 0 as the start of a new message and reset part_len, so
> one lost fragment does not cause the next valid message to be dropped.
> Check total for the CE/UE error IDs and add MC5_ERR_ID_CE/UE defines.
> 
> Changes in v3:
> If it is a split message then discard both the messages
> 
> Changes in v2:
> Sashiko comment
> "This is a pre-existing issue, but are offset and length validated before
> being used as indices?"
> 
>   drivers/edac/versalnet_edac.c | 60 +++++++++++++++++++++++++++++++++--
>   1 file changed, 58 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/edac/versalnet_edac.c b/drivers/edac/versalnet_edac.c
> index 9b1e1b38c032..a97ad789b1ef 100644
> --- a/drivers/edac/versalnet_edac.c
> +++ b/drivers/edac/versalnet_edac.c
> @@ -64,6 +64,8 @@
>   #define NUM_CONTROLLERS			8
>   #define REGS_PER_CONTROLLER		19
>   #define ADEC_NUM			19
> +#define MC5_ERR_ID_CE			18
> +#define MC5_ERR_ID_UE			19
>   #define BUFFER_SZ			80
>   
>   #define XDDR5_BUS_WIDTH_64		0
> @@ -587,6 +589,49 @@ static const guid_t amd_versalnet_guid = GUID_INIT(0x82678888, 0xa556, 0x44f2,
>   						 0xb8, 0xb4, 0x45, 0x56, 0x2e,
>   						 0x8c, 0x5b, 0xec);
>   
> +static bool msg_is_valid(struct rpmsg_device *rpdev, struct mc_priv *mc_priv,
> +			 const u32 *result, int len)
> +{
> +	u32 total, length, offset, error_id, expected;
> +
> +	if (len < ERROR_DATA * sizeof(u32)) {
> +		dev_warn_ratelimited(&rpdev->dev,
> +				     "Rejecting message shorter than header: %d bytes\n",
> +				     len);
> +		return false;
> +	}
> +
> +	total    = result[TOTAL_ERR_LENGTH];
> +	length   = result[MSG_ERR_LENGTH];
> +	offset   = result[MSG_ERR_OFFSET];
> +	error_id = result[ERROR_ID];
> +
> +	if (!offset)
> +		mc_priv->part_len = 0;
> +
> +	if (length > REG_MAX || offset > REG_MAX - length ||
> +	    offset + length > total || total > REG_MAX ||
> +	    offset != mc_priv->part_len ||
> +	    len < (ERROR_DATA + length) * sizeof(u32)) {

1. The "length > REG_MAX" check is redundant since "length <= total - 
offset", "total <= REG_MAX" and "offset >= 0".

2. As "offset + length <= total", "total <= REG_MAX", offset + length 
will be less than REG_MAX (equivalent to 'offset > REG_MAX - length').

These 2 redundant checks can be removed.

> +		dev_warn_ratelimited(&rpdev->dev,
> +				     "Rejecting message: offset %u length %u total %u len %d\n",
> +				     offset, length, total, len);
> +		return false;
> +	}
> +
> +	if (error_id == MC5_ERR_ID_CE || error_id == MC5_ERR_ID_UE) {
> +		expected = mc_priv->num_ctrl * REGS_PER_CONTROLLER;
> +		if (total < expected) {
> +			dev_warn_ratelimited(&rpdev->dev,
> +					     "Rejecting short report for error ID %u: %u registers, expected %u\n",
> +					     error_id, total, expected);
> +			return false;
> +		}
> +	}
> +
> +	return true;
> +}
> +
>   static int rpmsg_cb(struct rpmsg_device *rpdev, void *data,
>   		    int len, void *priv, u32 src)
>   {
> @@ -599,11 +644,22 @@ static int rpmsg_cb(struct rpmsg_device *rpdev, void *data,
>   	const char *err_str;
>   	u32 *adec_data;
>   
> +	if (len < (int)sizeof(struct cdx_dword)) {
> +		dev_warn_ratelimited(&rpdev->dev,
> +				     "Message too short (%d bytes)\n", len);
> +		return 0;
> +	}
> +
>   	if (*(u8 *)data == MCDI_RESPONSE) {
>   		cdx_mcdi_process_cmd(mc_priv->mcdi, (struct cdx_dword *)data, len);
>   		return 0;
>   	}
>   
> +	if (!msg_is_valid(rpdev, mc_priv, result, len)) {
> +		mc_priv->part_len = 0;
> +		return 0;
> +	}
> +
>   	sec_sev = result[ERROR_LEVEL];
>   	error_id = result[ERROR_ID];
>   	length = result[MSG_ERR_LENGTH];
> @@ -644,7 +700,7 @@ static int rpmsg_cb(struct rpmsg_device *rpdev, void *data,
>   	case 16:	err_str = "HNICX Correctable error"; break;
>   	case 17:	err_str = "HNICX Non-Correctable error"; break;
>   
> -	case 18:
> +	case MC5_ERR_ID_CE:
>   		p = &mc_priv->stat;
>   		memset(p, 0, sizeof(struct ecc_status));
>   		p->error_type = MC5_ERR_TYPE_CE;
> @@ -655,7 +711,7 @@ static int rpmsg_cb(struct rpmsg_device *rpdev, void *data,
>   			}
>   		}
>   		return 0;
> -	case 19:
> +	case MC5_ERR_ID_UE:

Using MC5_ERR_ID_UE and MC5_ERR_ID_CE instead of 19 and 18 is not 
related to bounds validation. Is it required here?

Is this required at all as there are 'case 16', 'case 17' etc? If 
required, why not do it for all of them (like 'case <nm>' -> 'case 
<ERR_SCENARIO_MACRO_XYZ>')?

>   		p = &mc_priv->stat;
>   		memset(p, 0, sizeof(struct ecc_status));
>   		p->error_type = MC5_ERR_TYPE_UE;

