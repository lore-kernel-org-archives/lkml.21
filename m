Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.79.60.221
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797752640;
	b=RZTLz5xkem0lsi13Kh7NV3gAxlxqyxB/25fttWOuKIGOMv2U5VPKqDbBQbBj+87tBCS8
	 Yq2udF6mEX6h7J8h209zE2OAtfcPbuAiCV807X6ZvKUjt5xa1izbKm+VoLV/VWYZ4/R1V
	 1u3egkOMuIJEpooDy2oxFS7AAA1TB6QTQW6jl+p18m+zwAzRir/I/9kMd1xHnBX3T1Cb9
	 QY/H4VXTFjsHNrXmR8ItvJbSMwodwusj5lkRvAws7tPDZdClgpgIgdiGKs8b9IRThqRsU
	 MBbeDJwbJ9R3uEWorN08hlb7a2DQf2cctwlEptkGgwDl0tz2yP/T05aZJ4cEsW5KCvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797752640;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=x34Vap0JdfUQLdbXcfgRjdIhEho3/xPinKd9gtMS59s=;
	b=DvYNbb5iqtuYYL786q1U3tM56kow27PsQNtBLGMvR6JbQlbV0TDsyxasQuv/NzM1uFHQ
	 Py2SyCKdaiy5ps+cw139vn47Th6OGUfFuNwtX4D/P+Eki7TY1f9slnrlp/UFoDUGTp3ue
	 fB+q8jFb3NGVmgWlUgnYcSnkdEotIFJVlgQPQp+eC70827JC0bnrtIHDagsYdm8O/P+EV
	 CUaOzJBPRsqRgMr5kSc8fcpybzq5O1ehcjjiOzTU/F8amQ5MVpZrHVI5ACqbUVAT8KS8V
	 BVA6oRE5u24i+BGeRda4o1vT68K2jZ1qN5rmMnygI9ZpQjc0ThYV+TAiRm2Qob3C6Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=Wa4rnLzO;
	arc=none smtp.remote-ip=210.79.60.221
Received: from mail-m60221.netease.com (mail-m60221.netease.com [210.79.60.221])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D90DC606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 07:43:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D90DC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=Wa4rnLzO
Received: from [172.16.12.90] (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 718f7c18c;
	Sun, 20 Dec 2026 15:43:48 +0800 (GMT+08:00)
Message-ID: <cf9c5892-f123-4a40-8331-a1686a7fdb40@rock-chips.com>
Date: Sun, 20 Dec 2026 15:43:45 +0800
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
Subject: Re: [PATCH v2 2/3] drm/rockchip: vop2: Extract HDMI PHY PLL parent
 selection helper
To: Alexey Charkov <alchark@flipper.net>, Chaoyi Chen <kernel@airkyi.com>
Cc: Sandy Huang <hjc@rock-chips.com>, =?UTF-8?Q?Heiko_St=C3=BCbner?=
 <heiko@sntech.de>, Andy Yan <andyshrk@163.com>,
 Damon Ding <damon.ding@rock-chips.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261219-vop2-check-dclk-v2-0-9b60655e3cd6@rock-chips.com>
 <20261219-vop2-check-dclk-v2-2-9b60655e3cd6@rock-chips.com>
 <CAKTNdwGRN0V3WFTi1AMtM7KOn8sH2_KetcHHKHq3CyKc0AdxPA@mail.gmail.com>
Content-Language: en-US
From: Chaoyi Chen <chaoyi.chen@rock-chips.com>
In-Reply-To: <CAKTNdwGRN0V3WFTi1AMtM7KOn8sH2_KetcHHKHq3CyKc0AdxPA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa29268236503a7kunm4d4e969a2edbca
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZGk9CVh8fHhoaS0gaQ0sYT1YVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pKQk1VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
	b=Wa4rnLzOwVKRgJSaaBE8+WeifD00SPo3JBYhWo6GIgpLhaoM/aAy84wuKoP0M8D+aSkR9UZCNgz8Km5AspWxvk/Sh5W7JZk1VZIQWehvAHnKa2y6ePDY6+htVY2ON+VQOMRzPauI7JNx2xMP7YhgAtEp5+hYZhBX4GgN1gWSJTw=; s=default; c=relaxed/relaxed; d=rock-chips.com; v=1;
	bh=x34Vap0JdfUQLdbXcfgRjdIhEho3/xPinKd9gtMS59s=;
	h=date:mime-version:subject:message-id:from;

Hi Alexey,

On 12/20/2026 12:30 PM, Alexey Charkov wrote:
> Hi Chaoyi,
> 
> On Sat, Dec 19, 2026 at 11:33 AM Chaoyi Chen <kernel@airkyi.com> wrote:
>>
>> From: Chaoyi Chen <chaoyi.chen@rock-chips.com>
>>
>> Move the HDMI PHY PLL parent selection out of vop2_crtc_atomic_enable()
>> into a helper for reuse.
>>
>> Signed-off-by: Chaoyi Chen <chaoyi.chen@rock-chips.com>
>> ---
>>  drivers/gpu/drm/rockchip/rockchip_drm_vop2.c | 44 ++++++++++++++++++----------
>>  1 file changed, 28 insertions(+), 16 deletions(-)
>>
>> diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
>> index 76d151b8bc52..c7e68981707d 100644
>> --- a/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
>> +++ b/drivers/gpu/drm/rockchip/rockchip_drm_vop2.c
>> @@ -1816,6 +1816,33 @@ static bool vop2_hdmi_phy_pll_usable(struct drm_atomic_commit *state,
>>         return rate && rate <= HDMI_2_0_TMDS_CHAR_RATE_MAX_HZ;
>>  }
>>
>> +static inline struct clk *vop2_hdmi_phy_get_parent(struct vop2 *vop2,
>> +                                                  struct drm_crtc *crtc,
>> +                                                  struct drm_atomic_commit *state,
>> +                                                  struct drm_crtc_state *crtc_state)
>> +{
>> +       struct clk *pll_hdmiphy = NULL;
>> +       struct drm_encoder *encoder;
>> +
>> +       drm_for_each_encoder_mask(encoder, crtc->dev, crtc_state->encoder_mask) {
>> +               struct rockchip_encoder *rkencoder = to_rockchip_encoder(encoder);
>> +
>> +               if (rkencoder->crtc_endpoint_id == ROCKCHIP_VOP2_EP_HDMI0)
>> +                       pll_hdmiphy = vop2->pll_hdmiphy0;
>> +               else if (rkencoder->crtc_endpoint_id == ROCKCHIP_VOP2_EP_HDMI1)
>> +                       pll_hdmiphy = vop2->pll_hdmiphy1;
>> +               else
>> +                       continue;
> 
> I'm wondering if this clock source is also applicable to eDP?
> 

The current code only works for HDMI, but I think it can be generalized to 
any display interface.

-- 
Best, 
Chaoyi

