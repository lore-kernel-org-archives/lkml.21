Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.33.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798882567;
	b=bR5Rc2W5wK1MFXlqcNymHfqUOtmqGcMEG2WhDHvSvtYmaVfDmcnmm74w/ZO6DsOS7k/o
	 rSxcojWIy9197FjkZYSD0NO3wjwq1f9klDzCiRWxL/oCzxWiJW1C1Hegs/lcPFa3jBms2
	 JOZ+wzd8R1a3fn+zuHOqOG4UGP05yTM2lHWVv9sysUtKrJnCdcdyffehJP/6IfZmQFN7/
	 dLSegn0T/8iWtc+EIwOQxsSYiVWgvbnD/bAZ3uBMRGYoXYlZjMPa+cJ535ThgbuHrIrLb
	 3uWP2wv+OzSavPR/abWHs6EtCS0b22QxTXtZa8OxGgM2IwAay9SEkAIOOKHO83umwcA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798882567;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-CrossTenant-rms-persistedconsumerorg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=VdSBNTxrA2leQxu4bdUMV4/+npMQBehUHTF2/smtU14=;
	b=zOrTUYiODuTTKI9U0LpIsdXHI4cw8MYH+oEiCeRtFcPI065PTred4yXP/2/jmyMnEcHS
	 cVJugAXxjPGBhaG1rOLiQWrw8AQXtL8COx4i195HYzeUBwMGC5hFjTzOzCXoi2xeHAvxc
	 fo7KagkKWCkHimfBaPCNRBpINvnsOk3n3S75xhyUnneX/HV8PcAin9n2AnENU/Ln1MLUA
	 2Fa/bJ35ZlWww+ihAb6PJbgEvdK2G+Jv2jrYMMwJlMQzcYHdy1pLUn/7wnDrWJFO4y28f
	 4VsOL+m+bTLtwP3zU0+C2feUao8uoHxiVFsHmSbLK1/QHU4WoToFakpKnzDVjmKrwow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=SSS20KMU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.33.30
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazolkn19011030.outbound.protection.outlook.com [52.103.33.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1AF3606A698
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 09:36:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1AF3606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=SSS20KMU
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DoOC88034G9akju846B9opq2b+n4iB9+h+UuBM39ALXUnlKAV9hfEgcpaMZP6lCWdqQDig8hSlng60qLM2cbZiE0jdDK+/BYx7ZsOhbC517fiS2IA3dxXbhfoTrEUWoQHx2bGZ87zb+dG8XCIYFyJ4s1ZSwYEbGX6VHyy5j7Fz1X6OfMgr7V3KV2vAicUpnQZahDk048Y2c8q6c5M06vmPYVlz7Xm1eJ4wo2KCRAsAdD73Ah/orifsQVsbHyKqWMCVyfJ9jeYFXIDhiQ4wDsTDz7xPVcE60Fm4vnQxb6avJ/7ttkCClnKCKpIbnaJYPTvfPfG7nGWuOFX6pUkONZ2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VdSBNTxrA2leQxu4bdUMV4/+npMQBehUHTF2/smtU14=;
 b=iAl2g5zBgDCD5KfkxeRFt+o8MWk0DLLjN6uH9y8PJAsoR3iQnCXkTby1VIDmA3D+/G503LBjKYXWA1qnirwmRWt3yZTFc4AGFjA4Ygv9axVXAC6qo3pJO8S9rMLKL+BmyAhs3PJles17+WecvFzSz05vbByUH2dZB5f/WYnE1HrP9G3/b7VuPbRE2A2G/I0/Y5AVAf4e5UsuuPp3tqRNtbxIPq39YGkSBS+6lE0qnBM85ndF0fMytlybTSt3tpG1irkdXBRip8yK2Zl7XotqXTF9SOZb4XBbdv+k8iCZ00v4GLgNYwKNJIyV+4FYi+jA1mbOHeUUX0LhZsyNk5tbJA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VdSBNTxrA2leQxu4bdUMV4/+npMQBehUHTF2/smtU14=;
 b=SSS20KMUQ7pBD9x5ojq4wzoX2r29ZYJEIJZqc4x6wBYvR59n2rGAwpO1MAfNZpefXgnMutpxOWIFSIPI4yAfwKdx02gB1hd0dX8l9AktgGNMC46ICYOSxX+Bc9x+301s5UNeSMpirNYVsqQdLCv6xFEZ3hyVGIpWkqupswHJlvFSbO3xZiEQfD9X+SjzTzWPqMx8Sru1YuIdCSEgFqZKcUipL4kwFwHvU8mz0ycL3IDQClcFW2T5Os4sJeztDoUX0R+C8UbnbGxj+XpOqr19So8uvdyghLYqM7RV3DUsUdMzAnzb2NZ6eWw0qRX4uEOJeBExlt+DcNhY26+VqgkdmA==
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM (2603:10a6:10:641::19)
 by DBBP194MB0970.EURP194.PROD.OUTLOOK.COM with HTTP via P2P; Sat, 2 Jan 2027
 09:36:03 +0000
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554]) by DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554%7]) with mapi id 15.21.0779.012; Sat, 2 Jan 2027
 09:36:03 +0000
From: James Sawyer <jamessawyer@outlook.com>
To: Tejun Heo <tj@kernel.org>, Peter Zijlstra <peterz@infradead.org>
CC: Daehyeon Ko <4ncienth@gmail.com>, Henry Martin <bsdhenrymartin@gmail.com>,
	Ingo Molnar <mingo@redhat.com>, Juri Lelli <juri.lelli@redhat.com>, Vincent
 Guittot <vincent.guittot@linaro.org>, Dietmar Eggemann
	<dietmar.eggemann@arm.com>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] sched/autogroup: Fix task_group UAF during thread
 creation
Thread-Topic: [PATCH] sched/autogroup: Fix task_group UAF during thread
 creation
Thread-Index: AQHdmpyuqVxHYErzO0i9fxzs5sr9Jw==
Date: Sat, 2 Jan 2027 09:36:03 +0000
Message-ID:
 <DU4P194MB2971A7332E0E539EB29D7AC1A72DA@DU4P194MB2971.EURP194.PROD.OUTLOOK.COM>
References: <20261023013631.881730-1-4ncienth@gmail.com>
 <20261103114557.GJ1813469@noisy.programming.kicks-ass.net>
 <477c7b868652b4d9152ef61c4c94fe16@kernel.org>
In-Reply-To: <477c7b868652b4d9152ef61c4c94fe16@kernel.org>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: DU4P194MB2971:EE_|DBBP194MB0970:EE_
x-ms-publictraffictype: Email
client-request-id: c8886d8d-9123-4429-9bf4-280b676edbb2
request-id: 3f5585b3-8cbc-45e7-1224-08df68b3d158
x-ms-office365-filtering-correlation-id: 3f5585b3-8cbc-45e7-1224-08df68b3d158
x-microsoft-antispam:
 BCL:0;ARA:14566002|22091999003|261223233016899003|31061999003|8062599012|38102599003|8060799015|55001999006|24021099003|19110799012|24121999003|37011999003|15080799012|51005399006|4140399003|25031999004|25010399006|440099028|3412199025|4302099013|10035399007|102099032|1602099012|12091999003|40105399003;
x-microsoft-antispam-message-info:
 =?utf-8?B?ZHQyV1hqVFJEMmZLQW5GRlNyTjhCRlVnMXRyZngxYldwTm93R0FQK0FkSTE3?=
 =?utf-8?B?NENBM2Q3dkJUczZlZGNJbzA0MTdUV1N4MmNGVVpkZlVRZC90WnlXenNlby9q?=
 =?utf-8?B?Ull0QnpBdjV2VnptZUI2c29hQ1ZwRFBXTE5xRDgzdVlGakozWUNKWllkT29W?=
 =?utf-8?B?cnMvbWE1dDZKSlROOWFmekdSblpBeGdaalh4anBJU1NQUUtDcHNTSzMyc3Zv?=
 =?utf-8?B?dUhjWkY2cFVsZUx0SEwxNVVqU3pJY0crbGdvejdBaWdPaWt4RHo1SDUvcmpn?=
 =?utf-8?B?dWN6bHBzV2dNT1ZqR0dtVkptWDYzK0taYjNkdXRIWHlDQngyY3VZVHE5UzFU?=
 =?utf-8?B?UnBJemVOVjBSaGU4V1lFaEp3RXFITU9IT0VpY0o0cEUzSGUzNnlla1kxL2dx?=
 =?utf-8?B?bFFqOFpOTUpSZndoL1ZtdDhzZ2dvSkxrNDVSY0hkekw4aEJaYTdQM3BrOG1B?=
 =?utf-8?B?ZC95ZXBCaitGVVZWNXpZNk5VczIyN0FNU2xWY2FFbUlENmVFdCtSRHhsWUxN?=
 =?utf-8?B?WkVISEo4YlF5TkdIYXRVbzVEM0U4NzFNZUVQNkd1c1UyQm5FelA1aERqUzJx?=
 =?utf-8?B?OTdyZUppVWNSUWg1R3dxekNEMEFTbjJXaUlRcXlmUzhjdXRnQmRWdHY3a2hu?=
 =?utf-8?B?bEpBUmJDNHczcVlSTnhDdzJXZ3lVZXUyQ0lYNHkyRnV5d3VJRnYzK3l5Z3pm?=
 =?utf-8?B?T1BxZ0p1ZkFrblFsaXFReXpKOWlzUzUwbm9JMnhMK3FoMmZkOFFHOTJaaXJM?=
 =?utf-8?B?SFRmdkI3UnJvbGNmTktoZlBpSzZOMDkxc0JGYlRUNGN1aCt0bjVYTjhNODd2?=
 =?utf-8?B?Q2ZaUWhkdUtLZUZUd3NLQzNOWENFcmxsdlJ3NDZnczdYMU5rclZCaW1RTDVk?=
 =?utf-8?B?bTRKUWxZTVY2N1paTDhXYUo0Y3ZrbmtIaHYrUEF0emczeWdOdGkzcldpRDFB?=
 =?utf-8?B?YXlsWUNUNlI0aVRaaVdaNWhwWlI5YnR5ejBiOFF1T0tyc0lsUHJQN3RwVExC?=
 =?utf-8?B?eENUUlpubHlqQWcxLzVOVW5Pbmp5NFlwamJ3aDMwYjBERExEczFVamhtQ0p4?=
 =?utf-8?B?L1hTMW44eit5RCtOOCs0dGN6b0xRVEg0VGxUZFRqZnFza1hKSWlSNDRlL2E2?=
 =?utf-8?B?ckRNK3c4Wml4blhBdDUxK3Z1U2JiV2lVVXB2YllocTZ4V0xPWDBUc0EyZDlo?=
 =?utf-8?B?RGI1NTBON2ZmWFQ3WVRtS2JKYk5MK1dTQjB2SzNRQnFhcjRtbzJ4TVRudUtK?=
 =?utf-8?B?aXcwWUNlM1dVWnRLTTZhY01WWERGTXBCbEQrL2U3N3c4andici9wZnFZNVBF?=
 =?utf-8?B?VGszcUVVbkFEVkIrWjkvdk9Da0Q0Zi9oU0FONkRWaFRsMzZzV1lCdTZ6WWEv?=
 =?utf-8?B?OC9tWFdCUVl5SEYweG9LdEViSjlYM2daYWV5SmI1NGNWZ0FQcFhtQ0p3MmMw?=
 =?utf-8?B?SEc0K0habEEvcjdkdVo1RzdNY1Z4WEowLzVlM0txN0dYeGJZT3FYUHVPNzEz?=
 =?utf-8?B?Nk05TUFMSVlwSHR1cUtWMm9NREVRUk01aVpBZ00rTUVRWGtZeEE5TFZjWld6?=
 =?utf-8?B?QWUxdHpvRGRqbzJjbU5yUVE1eVZueG4zeW50VW5PSXliUk5uQ2ZaM2UzUWNX?=
 =?utf-8?B?MXd6ZWQvNjJHcmg1akVjaThJUDNBWmc9PQ==?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?RUl5TzEzalJNcDRZMmNNeWVRWTY3WEZ2YWcvMW50bWFpeE9HWW5qVTJwZ2VH?=
 =?utf-8?B?ZkRZRTdpbERMbjc2bG5GVERLYWh2YjViZFBacnhXakwrU3hsWTVpR1JvQTFL?=
 =?utf-8?B?aUV4TklMV2NzL0o1VTkvbHppR3g2R1NJRlVWNDVNaGh5ekRIc3RscnBxeG1q?=
 =?utf-8?B?UUJCcm9UemxzR0FYaHVpYkplbFBmNFFtbGVkQnZlWVhtOVdHMjVObkUxRlRr?=
 =?utf-8?B?dENFbWpNWTJKd24rZU52RGZoRS9kbFlmTGJSa2pVU01VTkR4SjhibXFqelpw?=
 =?utf-8?B?VkY3d0FRcTMzUmxOSzlPY3dSNFVFd0VySXl4VldQTVNCQU4yTStpZUFweHVD?=
 =?utf-8?B?dkdQakQrWnRyVnRZelFUSVN1TUZ6MFBzUmpsckQyUktLVUM3OEVQRUU0TlFM?=
 =?utf-8?B?TVVZWnVpVFZWNVFoWGFhU1Z5WWw2Y2N3OU9TaGd4UTFnVHZwcmNLcDJZRThq?=
 =?utf-8?B?TGJqMFdOZVJOaUpxTC96dkZBUU9BU0tJbEg4cHpCajlCRHNiU045RkFIK0xI?=
 =?utf-8?B?YkM4WHFuUXVrNVdNTk1QZ2lDT2tUbjZORzBmL0FSVEQwQXFScDFZVG9ES01E?=
 =?utf-8?B?QTV0ZTloRCtUZlAwOCtmWmduYjB1bnFmUmliYmhRNXJNQ2lOTnJTbHhBbW9N?=
 =?utf-8?B?WWVPRG5ka3U0ZlJIRTQvYWw0VlZ3QytuKzR3TmxleTFMYlFSaUgyMEJHTFRW?=
 =?utf-8?B?MHd0UVlvNnk2dGJHcmpnOGRVVjBZQUlKdVhjckhqcnVPeThWS1cydzJ1RUVW?=
 =?utf-8?B?aUxsdENScGxlVzdXcS9SNkNSbzQ1MnRNYkgrTVNqZXRybkRJOTBQQ2dFYzFi?=
 =?utf-8?B?TmVXT3JwZTdYVG9sRHRMSUhwcTJvQWFiVEZSYmp2cTdqRkkwR0JmdHhWRnpX?=
 =?utf-8?B?Zm82RitnUXkrNXl6dEw0NlRWQSsxZlVVQm9oeXVWOGJ1MUZuRUNITEpwQ0Q2?=
 =?utf-8?B?S0RnT2Q4UDBOK3RHV1djSVVxNXhxTXJqTlBVRytrMFFXamRqN3ByUk5tdjM2?=
 =?utf-8?B?RnVKMVd3Qys5R3FGekkwWllsV3g1LzlkYm9reGxHWW10dk4xRG9wSDErVFJh?=
 =?utf-8?B?aWF3NGJXQmUvNVVlYVlvM2dPRjliaURhbG5qbzdtaXZNTnpKdm0zYjRZRC9y?=
 =?utf-8?B?dWsrMG9ucEh2bW10WXl1VzAvaGtHRDhjV3F6Rzc1Q1JSaEcvb1dTU1E3N0Q1?=
 =?utf-8?B?RlpoV2RTdlB1SEVzSWZ2Yy84TXdTME9qTy82NU1iVEVoMHFFQjZFUUp3UldF?=
 =?utf-8?B?b3IrSkF3ZnAzQ0xKckdNd0tZWjhZcmFBU2hlYUR5MEJpNGFFbDhWUWVXM2Zk?=
 =?utf-8?B?b3pndzhzb1FobFFaaHRxTmNpS3JkTjNodFFLM2F3NkY4NUIzQ2RvT2s3Z2Zq?=
 =?utf-8?B?RkZXRTdxWEhqNXk1RlJJay8yR1oyVlQyWks1WjAvd014c3AwZkxSdytZNVNy?=
 =?utf-8?B?VjQrcXZtcnRPdWtVb2s5RlNFOGFzWGJDd2hRMVZJUEFhcDAvOWtyZm0xUVEw?=
 =?utf-8?B?OTRSTU9yKzVBM25RVGN4ZzUxdkVYcVBXNEJRS3JnS0VoTUV1SjZqb2hVcnNH?=
 =?utf-8?B?bEJEcFJDNjVDbEZkQW1mT3dHOE9LdjdpNzhGbFlpeGhkNUZWMEFzLzFJeTg2?=
 =?utf-8?B?SDJpUk01Mjhrckp6TmF2NmNGNDVteWtiVE1OVDIyU1VaM3dTN2dQZFV1RFBs?=
 =?utf-8?B?alNBcmVTQlFZNHhIUGdIaE1JZm1OZDlTNXBkSDRFQmRxa2c4QXM1M3h1a29D?=
 =?utf-8?B?cThNRDNORmtLMm5TY094WGY2UDBxSkIwdWIrK3c3eklYNm5vTkhHYVpNWHll?=
 =?utf-8?B?VlJmWVFUdjB2NEJvaEpiU3N6eHd2V0VPeVVLREZ4SlllYnRiUVdFVXBrTmNi?=
 =?utf-8?Q?IjkrHL/wQe6cD?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <EDDFA570AEEE4D4680D57B435BCBA33D@EURP194.PROD.OUTLOOK.COM>
Content-Transfer-Encoding: base64
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 3f5585b3-8cbc-45e7-1224-08df68b3d158
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Jan 2027 09:36:03.0445
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBBP194MB0970

T24gVHVlLCBOb3YgMDMsIDIwMjYgYXQgMDc6NDI6MjRBTSAtMTAwMCwgVGVqdW4gSGVvIHdyb3Rl
Og0KPiBTZXBhcmF0ZWx5LCB0aGVyZSdzIGEgcHJlLWV4aXN0aW5nIG1pc3BsYWNlbWVudC4gSWYg
c2V0c2lkKCkgbGFuZHMgYWZ0ZXINCj4gdGhlIG5ldyB0aHJlYWQgaXMgb24gdGhlIHRocmVhZCBs
aXN0IGJ1dCBiZWZvcmUgY2dyb3VwX3Bvc3RfZm9yaygpIGxpbmtzDQo+IGl0IHRvIGl0cyBjc3Nf
c2V0LCBzY2hlZF9jaGFuZ2VfZ3JvdXAoKSBzZWVzIGluaXRfY3NzX3NldCBhbmQgcHV0cyB0aGUN
Cj4gdGhyZWFkIGluIHRoZSBhdXRvZ3JvdXAsIG9yIGluIHJvb3RfdGFza19ncm91cCB3aXRoIGF1
dG9ncm91cCBkaXNhYmxlZCwNCj4gZXZlbiB3aGVuIGl0cyBjZ3JvdXAgaXNuJ3Qgcm9vdCwgYW5k
IGl0IHN0YXlzIHRoZXJlLg0KDQpUaGlzIGxldHMgYW4gdW5wcml2aWxlZ2VkIHByb2Nlc3MgbGVh
dmUgaXRzIGNncm91cCdzIENQVSBsaW1pdC4gVGhlDQptaXNwbGFjZWQgdGhyZWFkIGlzIG5vIGxv
bmdlciB1bmRlciBjcHUubWF4IHVudGlsIGl0IGV4aXRzLCBhbmQgZWFjaCBuZXcNCnByb2Nlc3Mg
aXMgYW5vdGhlciB0cnkuDQoNCkkgdGVzdGVkIGl0IHdpdGggYSBwcm9ncmFtIHRoYXQgY3JlYXRl
cyB0aHJlYWRzIGluIG9uZSB0aHJlYWQgYW5kIGNhbGxzDQpzZXRzaWQoKSBpbiBhbm90aGVyLCA2
MDAgcHJvY2Vzc2VzIGZvciBlYWNoIHJ1bi4gSXQgcmFuIGFzIHVpZCAxMDAwIGluIGENCkRvY2tl
ciBjb250YWluZXIgd2l0aCAtLWNwdXMgMC4yLCBhbGwgY2FwYWJpbGl0aWVzIGRyb3BwZWQgYW5k
DQpuby1uZXctcHJpdmlsZWdlcywgb24gYSAyLUNQVSBWTSB3aXRoIFVidW50dSA3LjAuMC01NjoN
Cg0KICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgcnVucyBvdmVyICAgICAg
aGlnaGVzdCBDUFUgdXNlDQogICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICB0
aGUgbGltaXQNCiAgd2l0aG91dCBzZXRzaWQoKSAgICAgICAgICAgICAgICAgICAgIDAgb2YgMiAg
ICAgICAgIDAuMDggQ1BVcw0KICB3aXRoIHNldHNpZCgpICAgICAgICAgICAgICAgICAgICAgICAg
NyBvZiAxMiAgICAgICAgMS4yMSBDUFVzDQogIHNhbWUsIHNjaGVkX2F1dG9ncm91cF9lbmFibGVk
PTAgICAgICA2IG9mIDEwICAgICAgICAxLjIxIENQVXMNCg0KL3N5cy9rZXJuZWwvZGVidWcvc2No
ZWQvZGVidWcgc2hvd3Mgc3VjaCBhIHRocmVhZCB1bmRlciAvYXV0b2dyb3VwLU4uDQpUaGF0IG9u
ZSB3YXMgaW4gYSBzeXN0ZW1kIHNjb3BlIHdpdGggQ1BVUXVvdGE9MjAlLg0KDQpJIGFsc28gcmFu
IGl0IG9uIG1haW5saW5lIDQyODJjYTg5MzFiYiBpbiBRRU1VLCBpbiBhIGNncm91cCB3aXRoIGNw
dS5tYXgNCnNldCB0byAyMCU6DQoNCiAgbWFpbmxpbmUgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgIDcgb2YgMjAgICAgICAgIDAuOTQgQ1BVcw0KICBtYWlubGluZSArIFBldGVyJ3MgZGlmZiBm
cm9tIE5vdiAzICAgNSBvZiAyMCAgICAgICAgMC44OSBDUFVzDQoNClNvIHRoZSBjaGFuZ2UgZm9y
IHRoZSB1c2UtYWZ0ZXItZnJlZSBkb2VzIG5vdCBjb3ZlciB0aGlzIG9uZS4NCmF1dG9ncm91cF9w
b3N0X2ZvcmsoKSBza2lwcyB0aGUgdGhyZWFkLCBiZWNhdXNlIGl0cyBzY2hlZF90YXNrX2dyb3Vw
IGlzDQp0aGUgYXV0b2dyb3VwIGJ5IHRoZW4gYW5kIG5vdCByb290X3Rhc2tfZ3JvdXAuDQoNClRo
ZSBvbmx5IGxhdGVyIHBhdGNoIEkgZm91bmQgaXMgSGVucnkgTWFydGluJ3MgZnJvbSBOb3YgMjMg
WzFdLiBJdCByZXR1cm5zDQplYXJseSB3aGVuIHRoZSB0aHJlYWQncyBDUFUgY2dyb3VwIGlzIG5v
dCB0aGUgcm9vdCwgc28gZnJvbSByZWFkaW5nIGl0LCBpdA0Kd291bGQgbm90IGNvdmVyIHRoaXMg
ZWl0aGVyLiBJcyBvbmUgb2YgeW91IHdvcmtpbmcgb24gdGhpcz8gSSBoYXZlIG5vDQpwYXRjaCwg
YnV0IEkgY2FuIHRlc3Qgb25lLCBhbmQgSSBjYW4gc2VuZCB0aGUgcHJvZ3JhbSB0byB5b3Ugb2Zm
LWxpc3QuDQoNClRoaXMgbWFpbCB3YXMgd3JpdHRlbiB3aXRoIHRoZSBoZWxwIG9mIGFuIEFJIGFz
c2lzdGFudCAoQ2xhdWRlKSwgd2hpY2gNCmFsc28gd3JvdGUgdGhlIHByb2dyYW0gYW5kIHJhbiB0
aGUgdGVzdHMuDQoNClsxXSBodHRwczovL2xvcmUua2VybmVsLm9yZy9zdGFibGUvMjAyNjExMjMw
ODEzNTIuMzU3MDE2NC0xLWJzZGhlbnJ5bWFydGluQGdtYWlsLmNvbS8NCg0KVGhhbmtzLA0KSmFt
ZXMNCg==
