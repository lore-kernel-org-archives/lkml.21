Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797818670;
	b=H3obHDnEXVJmfGSxvTZI9k8ccBvMLBCP5z39sCOoaMOhYItt4zidQpe2SRMxmyEho2eA
	 MrXZ8PaDh/AuJfAQYXrZasL69t6nDKNZcXoi8zyc7Z4nfYsVX/hUiY4DpSEHl6V52Eu0D
	 4mVXEEEbw2ivuzGNe/PRBNFOhXPblVg3lMNTEJ4UbKWa+2r7oKdmgcAsbQONSh9GEkJuu
	 EVrwN7H+WSF5uEPan7YQR7zHlCgttVoh0lB5COV1CC8Kpc2LQj6PBURz3qfvUCSXf5bcg
	 Eq0oGlRBU8NgOI/xIl4/sH1mHAK3imudQfVsMChikFLyVqatrJYz7Su7RsrmkpJlhcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797818670;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=nwCWYIk96ku9E6MdAhWsyNu72GoPHrGXyAvcMzqKuqE=;
	b=MQ73a4RMGDxLEmJcKQpZk9VwO8M9MSvBkUNH7RhwNEc/H3jE6xDvxjlUL+dvEKQ2TIdo
	 C1HLyJUasxdLsdHapzJICrESA4gXj9v7wbSv/a9QnuaDkU1o4DP9yKhO51syXRZixjIl0
	 gHYvk1n1fBcbcX8Y89MuSiEVMqguyec2sEyXz9B6yzDyjnkS5AkMKR7p4RwlH2uaurB5f
	 274MsC83/v5K/E8qbf7EnuMjHD8H4tdV3bpILK1awQNah1EpKn54CAldO942EK57A02ao
	 JuVtpZqv7FBFJNZzC2cTGoAGjhYMedG+MI129dmkuieE/9gbGBskce4hJcA7VDJ4kVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=motor-comm.com;
	spf=pass smtp.mailfrom=motor-comm.com;
	arc=none smtp.remote-ip=115.124.28.99
Received: from out28-99.mail.aliyun.com (out28-99.mail.aliyun.com [115.124.28.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49419606A31A;
	Mon, 21 Dec 2026 02:04:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49419606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=motor-comm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=motor-comm.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.171887|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.0282697-0.000259195-0.971471;FP=12056994339786768207|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037034017;MF=kyle.switch@motor-comm.com;NM=1;PH=DS;RN=23;RT=23;SR=0;TI=SMTPD_---.kSKlfEL_1797818655;
Received: from 10.10.26.192(mailfrom:kyle.switch@motor-comm.com fp:SMTPD_---.kSKlfEL_1797818655 cluster:ay29)
          by smtp.aliyun-inc.com;
          Mon, 21 Dec 2026 10:04:19 +0800
Message-ID: <3a973699-eacd-4562-be82-c070950e5421@motor-comm.com>
Date: Mon, 21 Dec 2026 10:04:15 +0800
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
Subject: Re: [PATCH net-next v19 1/6] net: dsa: motorcomm: initialize
 dsa_switch based on chipid
To: David Yang <mmyangfl@gmail.com>
Cc: andrew@lunn.ch, olteanv@gmail.com, davem@davemloft.net,
 edumazet@google.com, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 linux@armlinux.org.uk, netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 david.laight.linux@gmail.com, ming.xu@motor-comm.com,
 xiaolin.xu@motor-comm.com, jianmin.wang@motor-comm.com,
 wei.zhang@gl-inet.com, sijia.huang@gl-inet.com, robh@kernel.org,
 willemb@google.com, mail@tioan.org
References: <20261215064004.2133749-1-kyle.switch@motor-comm.com>
 <20261215064004.2133749-2-kyle.switch@motor-comm.com>
 <CAAXyoMMfu+z21JwE4UNW4NXfjgerjxfhpnhP5yRa1+cD37q4dQ@mail.gmail.com>
Content-Language: en-US
From: Kyle Switch <kyle.switch@motor-comm.com>
In-Reply-To: <CAAXyoMMfu+z21JwE4UNW4NXfjgerjxfhpnhP5yRa1+cD37q4dQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


On 12/19/26 02:30, David Yang wrote:
> On Tue, Dec 15, 2026 at 2:40 PM Kyle Switch <kyle.switch@motor-comm.com> wrote:
>> +static const struct yt92xx_series *yt92xx_series_lookup(u32 major)
>> +{
>> +       if (major == YT9215_MAJOR || major == YT9218_MAJOR)
>> +               return &yt92xx_series_table[YT92XX_MODE_YT921X];
>> +       else
>> +               return NULL;
>> +}
> I'd rather do
>
> struct yt921x_info {
> ...
>      u8 extmode;
>      u8 series;
> ...
> };
>
> so you don't need to embed the lookup table in the code and eliminate
> series_lookup().
okay,will refactored in next version.
>
>> @@ -18,6 +18,7 @@
>>   #define  YT921X_SMI_READ                       YT921X_SMI_RW
>>
>>   #define YT921X_SWITCHID_NUM            4
>> +#define YT921X_AGEING_TIME_UNIT        5000U
> Is AGEING_TIME_UNIT related to SWITCHID_NUM? Better to group it with
> other constant macros.
Okay. thank you.
