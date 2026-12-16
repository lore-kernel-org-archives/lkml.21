Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445490;
	b=Eol/m/UUVt4IDCgpejlXEIQ4ap06H+KNdtTNoN91FFRxIHaecf1Wsx9BeUGWGEfRiiaO
	 At3Ie2heQ5r1h5jkZ1Fmw0bwt7olPq8OyEM1ci8oaYB2f8wo05M0OCIhftjn9M35Hu2DB
	 NPg9mQMioYrbbIF4mB8hJXaoVHbxZzUaTGYK87RHEk3Kt/wnhPozcl4SHik55o170wvkA
	 a/6bF43oVRC6LpkLDd+jMtrBU8NRJbFaSUr0k43suhod93Zx+qrOMd+Xs/Bi2eJuMte/e
	 PK2z9hbX7p9gafDi5SURh0ZS6VKM4uXaPBnzTPsmBButZ2nHU7i8Y6UAGVxLf7knwmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445490;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:User-Agent;
	bh=j8soU0r5mVMVZ50hJ32rzyPpEJd6bzOJiKyO5sh9H+U=;
	b=eViSRMc3+ak3+FGpFCHWki1Z25mhIT/1StTBz+m8XTz6uhpLqcoIqldCtVqa88NM6WEv
	 M4mJS3CEcXkZq5nAGJw+SQuDCWO02VRI44lKIQX1xJ9y4iVtpSKixtYrGXGOELkgfx62c
	 v2bxghpcg0mS9MSEK1W7XZA0cIbgXqdniUgeLnibCaRwD7BeeeImvl3RT+lr8vLi9gC+7
	 Yeqwl1U5IzeLqPT8+M2ukLhRvE/Vu4bZEn1Ks+iLbBPnRK18q92dMF/QDut3X+odmbCvd
	 TPtOLI06nlpkha2pLoORbD9N+7e6aJ1i0EGX7gr4krO6xBZLl/b+jjZoSiot6DDPAUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VNz4LdgB;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=WN8JwPOQ;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74E08606A337
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 18:24:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74E08606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VNz4LdgB;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=WN8JwPOQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797445488;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=j8soU0r5mVMVZ50hJ32rzyPpEJd6bzOJiKyO5sh9H+U=;
	b=VNz4LdgBhVvnN7tEgUyXKr2LXifk7iHSuMzn5xzcPSzBIWXHhcyDsziMAim0eswoyaH1kt
	F+Ba77pUhc0X6JXkrCNm9MNiCzLWyj94qMTAPEBHhRIWWy3W0r89atbYLs9B410h/pngYY
	a6vX/WLxmgpax3UOvC3Fa6MQQ3eYPMk=
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-609-4kqW3MD-NbOoKidE4lyZgQ-1; Wed, 16 Dec 2026 18:24:46 +0000
X-MC-Unique: 4kqW3MD-NbOoKidE4lyZgQ-1
X-Mimecast-MFC-AGG-ID: 4kqW3MD-NbOoKidE4lyZgQ_1797445486
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9308eafb465so130690385a.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:24:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797445486; x=1798050286; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-transfer-encoding
         :content-disposition:content-type:mime-version:references:message-id
         :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j8soU0r5mVMVZ50hJ32rzyPpEJd6bzOJiKyO5sh9H+U=;
        b=WN8JwPOQARtG4yXvV+7LWASyVdqbFy/UB3uYAcp0tC7+aVxP5FImhpmxvREiF1qlj+
         HJq9CxY9bxcB/qy/LvHM/VChuEygZZ6RFvBgotsomXpk/86EGYX598CBTATxl7NxVLqE
         9VZ4si8HwS/X2M9sr49gAWfkY1wRIkL96sl45DBVApn/8UuZ2SFRB3woxMpiTq2AzwGv
         erAjnIAknpSP85d28SYB/xEoZTTS+XgYW72GmKxtToXULNs6cbiW177nXwq0qW/detmg
         2dXcJEYaJA/4Bfpc+VWwqfEBP7RMxFaOGpBANWDmfOVdai0thtfC3TYGNl2UNylq6F+x
         muwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797445486; x=1798050286;
        h=user-agent:in-reply-to:content-transfer-encoding
         :content-disposition:content-type:mime-version:references:message-id
         :subject:cc:to:from:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=j8soU0r5mVMVZ50hJ32rzyPpEJd6bzOJiKyO5sh9H+U=;
        b=vBD35gcsGca/kto2iiHfuTqxeJ02fOpIZqiFF2s8b9PcyyT+7Vl3XjErpbg9emuHXG
         TNsqIM48ba2fpL2vhYKpM+E6YJRThb5cnQST2/yHsAc1+BU2Migy3M/pBi23dCWTHnfv
         jf5aJobQE1AjYolze+3Z/FA1ibwZL8pNJyYUuacyg+SEVmOHvfafi3XZijeiBq6bQgBB
         7gxppRq10IkxwpK4S+WpMlts0Az3tFqKhfihBSeKFoJ9101oNW5bsEEcsZsH36IeXJbd
         3JN8JdrFr6UbGcbMcrcfKcBeiEOPaatZfV6Ni4oIv0wZmQT/1+umdqBeVy76M6/scZ66
         627Q==
X-Forwarded-Encrypted: i=1; AL+hErE/dFgzVvqiZXijYsZCJDaKxZS0kKmmqcKSmvqfe6xhs+IxGIR88+hhgBAQKap84FYrUx6Ja1pM1kzfSZo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHgRN0KU24nRrcE9G7CxwB+arBFHhPiwyb942GOAhbF66a0VAi8
	feR/dUY9jPIro07FAjo7aFU93u/mYZVhU4ED6yX3wu5o0uKY/nqBp+/dF6dyk+g1DuxPn89z4jy
	/aeIEpxEJk3Yii9HQ1MxTCicQ8Yt7O2rwfjm665y93qs3ff8eO/HZXOpUVY8XbtIgUw==
X-Gm-Gg: AZFdTZeMqD2IffFwiyp6PfdL4J3wEX6pl5MOeJ94rmhaopJMnDuQTAuAPxNVgpa9QKp
	6uUVi6jYpF5hEYdUD/RtohtVL1ijvCgLk3pblLLT9rJiWLzVWdTMKDQZEWRVygi2TZ8bdTdAEJh
	6ZTXDIHH0H/DsLriMbWrM6Nh4+HQYKZQxzsSFeUSKiJJ5RNDhoPJyG5V1zzqT21NHIIxtc65Jxa
	cw4PpJJl3+hG0eWs6IVduMGYIL8pYLKiJ6w9gOJl3BY6Ab6qj1Xu36M3Op6PlZ4ZJctkS8LYEe3
	5dySfjC4cglF01EG968dq8ZpBNLaOiOmk7E6n3yBjIMzXmaeU/DypW7aPhitE/T5rdidIXy19cm
	RN8rSU9tS/9ir8Krj8iU4qmq8ZK8fy8M6sUQhcwM5BaKJf3Hh37HpTduKepkvoAY60CVa7tMtu7
	L7gNnHKuHp/A==
X-Received: by 2002:a05:620a:1a0c:b0:94c:8549:9a23 with SMTP id af79cd13be357-94d80327593mr573129785a.43.1797445486142;
        Wed, 16 Dec 2026 10:24:46 -0800 (PST)
X-Received: by 2002:a05:620a:1a0c:b0:94c:8549:9a23 with SMTP id af79cd13be357-94d80327593mr573120785a.43.1797445485428;
        Wed, 16 Dec 2026 10:24:45 -0800 (PST)
Received: from redhat.com ([23.25.77.22])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3df63bbasm234916185a.14.2026.12.16.10.24.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:24:44 -0800 (PST)
Date: Wed, 16 Dec 2026 13:24:43 -0500
From: Brian Masney <bmasney@redhat.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>, Peng Fan <peng.fan@nxp.com>,
	Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	Ian Ray <ian.ray@gehealthcare.com>,
	=?iso-8859-1?Q?Herv=E9?= Codina <herve.codina@bootlin.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org,
	imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH 0/5] clk: Use v2 rate calculation on i.MX8MP
Message-ID: <ayLXaz2iejHT8wZy@redhat.com>
References: <20261021-ge-clk-lcm-v1-0-246cc35b5ffb@bootlin.com>
 <atjIIHkoNwBVDO5b@redhat.com>
 <1jtsmch5id.fsf@starbuckisacylon.baylibre.com>
 <87h5icnzs9.fsf@bootlin.com>
 <1j8q3kkd8t.fsf@starbuckisacylon.baylibre.com>
 <87cxsvh6po.fsf@bootlin.com>
 <87sdzxbaeu.fsf@bootlin.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <87sdzxbaeu.fsf@bootlin.com>
User-Agent: Mutt/2.4.3 (2026-10-09)

Hi Miquel,

On Wed, Dec 16, 2026 at 02:52:09PM +0100, Miquel Raynal wrote:
> On 27/10/2026 at 09:45:55 +01, Miquel Raynal <miquel.raynal@bootlin.com> wrote:
> >>>> For rate negotiation, my suggestion would be to reuse what the
> >>>> framework already has: clock ranges, and re-running .determine_rate()
> >>>> on the children being dragged along, with the common ancestor's rate
> >>>> pinned. When that rate does not suit a sibling's range, other ancestor
> >>>> rates can be tried within the constraints, rather than giving up.
> >>>>
> >>>> clk_set_rate() is a best effort function. It tries to get as close to
> >>>> the request as possible, honoring the ranges of every clock along the
> >>>> path, and it is up to the consumer to decide whether the result is
> >>>> good enough. That decision is lost if the framework recomputes the
> >>>> rates of a sibling branch on its own. Ranges could help it decide:
> >>>> either "I'm fine with the new rate", or -EBUSY.
> >>>
> >>> I see an upside with this approach: we could keep one single rate
> >>> negotiation logic. But it still requires modifications to be done on a
> >>> per user basis to be enabled (but that is needed from your perspective).
> >>>
> >>> While I fully understand all the concerns expressed above, there has
> >>> been one minor point that arose while working on your series: it's
> >>> very hard to determine the tolerance beyond which the clock rate shall
> >>> be refused. Expect bikeshedding on a per driver basis.
> >>
> >> This is my point exactly. Each consumer is going to need to do its own
> >> thing and it is why I would prefer if the decision was not a core or
> >> a provider thing.
> >>
> >> A decision must be made somewhere. I don't really see where else it
> >> could be made than with the consumer. It is the only one which has
> >> any idea what it is trying acheive.
> >
> > I agree, the consumer must make that choice. But I just wanted to warn
> > against the risk of endless discussions about what this tolerance should
> > be in each and every user. Myself, I didn't know what tolerance would be
> > fine for my own case. 1% seems ok, it leaves enough room for the CCF to
> > find a working set of dividers without risking a breaking choice, but
> > maybe some day someone will come with a panel that cannot be supported
> > with this limit, and maybe 1.5 or 2% would have been okay for
> > them. Since that's a very empirical limit, expect some back and forth on
> > those. "Back and forth" also means "more load on clk maintainers".
> >
> >> If the range is about HW capability (from the clock side I mean),
> >> a range can be set from the provider. Some already do that and I
> >> think it is fine for that purpose. In the experiment I've provided,
> >> I did not enable the propagation logic in that case, on purpose.
> >> It could constrain the clock tree for clock that are actually
> >> unused. It still participate in the decision logic if a consumer
> >> enable it however.
> >>
> >>>
> >>>> What I'm suggesting is to treat any clock with a range as one that
> >>>> needs updating. Its consumer cared enough to tell us what it can and
> >>>> cannot cope with. That removes the need for a specific flag, and puts
> >>>> the rate policy in the consumer, which is where I'd prefer use case
> >>>> choices to live, rather than in the provider or the core. It would
> >>>> also fix clocks being dragged out of their range during an update.
> >>>> Presumably, a clock without a range does not care enough to give us a
> >>>> decider, so the framework has no basis to act on its behalf and keeps
> >>>> today's behavior. I think this behavior will keep on being good enough
> >>>> for the vast majority clocks out there and it is a lot lighter
> >>>> on the math side (which is already quite severe as it is)
> >>>
> >>> Well, yeah, I see we share conclusions :-)
> >>>
> >>>> I've been checking whether the idea is remotely feasible. It involves
> >>>> multiple planning stages and multiple tops. It is still very rough,
> >>>> but there is the beginning of something:
> >>>>
> >>>> https://github.com/jbrun3t/linux/commits/clk/clk-rate-range-update/
> >>>>
> >>>> Miquel, if you fancy trying it, please let me know whether it works
> >>>> for you. All you should need is to set a range on the clocks you care
> >>>> about.
> >>>
> >>> I managed to pull most of the clock patches in your branch and apply
> >>> them to my 7.2 branch (with a couple of tweaks). I then made the changes
> >>> to request a tolerance as you hinted (available below) in the two
> >>> relevant drivers: it worked as expected!
> >>>
> >>> While doing so, I realized the whole operation (set rate, set rate
> >>> range, get rate and verify) needs to be repeated almost identically in
> >>> every user of the "tolerance composition" logic, which probably
> >>> indicates that a core helper would be relevant instead. I had in mind
> >>> something like ~clk_set_rate_and_tolerance() which would do the
> >>> equivalent of my fsl_ldb_link_rate_set() and lcdif_pixel_rate_set()
> >>> helpers.
> >>
> >> Indeed, I suppose an helper could be introduced for that if we don't
> >> already have one. It does not even depend on the experiment presented
> >> here. As long as there is a user for it, it would be fine IMO.
> >>
> >> Maybe something that takes a rate and a ratio, like the duty cycle API
> >> ?
> >
> > Definitely.
> >
> >>>> Sorry for this rather long explanation.
> >>>>
> >>>> Brian, your series is what got this discussion going, I know a lot of
> >>>> efforts have gone into it already. I'd be glad to work on this together.
> >>>
> >>> In case that is relevant, here is below the code snippet which I used to
> >>> get my panels working after removing the assigned rates from the DTS on
> >>> i.MX8MP.
> >
> > I'll let you two discuss about the direction you prefer taking. From my
> > point of view there are good and bad sides on both, but they also both
> > work in my case.
> >
> > Let me know once settled and I will post an adapted patch series on top
> > of it to adopt the selected solution in the LDB and LCDIF cases (+ the
> > core helper discussed above, if relevant).
> 
> Any news on this front?
> 
> I don't want to intervene too much in this final decision, both
> solutions work and have downsides, yet it would be very nice to have
> these changes merged.
> 
> Brian's approach requires enabling on a per-clock basis (manual work)
> the users of the new approach, unless we allow ourselves to go for a
> brutal transition (I'm fine with this :) ).
> Link: https://lore.kernel.org/all/atjBBPgt72Pug6IY@redhat.com/
> 
> Jérôme's approach applies a bit more "by default" but there is still
> some kind of opt-in logic because drivers shall input a tolerance, which
> may lead to some bikeshedding on what is the correct tolerance in each
> case.
> 
> At least this is my current understanding, don't hesitate to correct me
> if I'm wrong, but I'd definitely like to see this moving so we can then
> tackle the other "big" problem, the prepare lock.

I'm currently in the process of cleaning up a sync_state series that I
posted that Sashiko ripped apart (as it does):

https://lore.kernel.org/linux-clk/20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com/

I'm focusing on getting this cleaned up, and to get a new version
posted. I'm taking some time off at the end of the year, so I know we'll
probably come back to a large backlog of patches to review.

Once I get caught back up on reviews, I want to spend some time to see
what can be done to address Jerome's concerns on this series.

Brian
